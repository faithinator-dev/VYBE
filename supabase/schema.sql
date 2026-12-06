-- VYBE baseline schema. Apply only to a dedicated VYBE Supabase project.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 username text not null unique check (username ~ '^[a-z0-9_]{3,24}$'),
 display_name text not null check (char_length(display_name) between 1 and 60),
 bio text not null default '' check (char_length(bio) <= 240),
 avatar_path text, cover_path text,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table if not exists public.posts (
 id uuid primary key default gen_random_uuid(),
 author_id uuid not null references public.profiles(id) on delete cascade,
 body text not null check (char_length(body) between 1 and 2000),
 media_path text,
 visibility text not null default 'public' check (visibility in ('public','followers')),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table if not exists public.post_likes (
 post_id uuid not null references public.posts(id) on delete cascade,
 user_id uuid not null references public.profiles(id) on delete cascade,
 created_at timestamptz not null default now(),
 primary key(post_id,user_id)
);
create table if not exists public.comments (
 id uuid primary key default gen_random_uuid(),
 post_id uuid not null references public.posts(id) on delete cascade,
 author_id uuid not null references public.profiles(id) on delete cascade,
 parent_id uuid references public.comments(id) on delete cascade,
 body text not null check (char_length(body) between 1 and 1000),
 created_at timestamptz not null default now()
);
create table if not exists public.follows (
 follower_id uuid not null references public.profiles(id) on delete cascade,
 following_id uuid not null references public.profiles(id) on delete cascade,
 created_at timestamptz not null default now(),
 primary key(follower_id,following_id),
 check(follower_id <> following_id)
);
create table if not exists public.bookmarks (
 user_id uuid not null references public.profiles(id) on delete cascade,
 post_id uuid not null references public.posts(id) on delete cascade,
 created_at timestamptz not null default now(),
 primary key(user_id,post_id)
);
create table if not exists public.conversations (
 id uuid primary key default gen_random_uuid(),
 created_by uuid not null references public.profiles(id) on delete cascade,
 is_group boolean not null default false,
 title text check(title is null or char_length(title) <= 80),
 created_at timestamptz not null default now()
);
create table if not exists public.conversation_members (
 conversation_id uuid not null references public.conversations(id) on delete cascade,
 user_id uuid not null references public.profiles(id) on delete cascade,
 joined_at timestamptz not null default now(),
 last_read_at timestamptz,
 primary key(conversation_id,user_id)
);
create table if not exists public.messages (
 id uuid primary key default gen_random_uuid(),
 conversation_id uuid not null references public.conversations(id) on delete cascade,
 sender_id uuid not null references public.profiles(id) on delete cascade,
 body text not null default '' check(char_length(body) <= 4000),
 media_path text,
 created_at timestamptz not null default now(),
 edited_at timestamptz,
 check(char_length(body) > 0 or media_path is not null)
);
create table if not exists public.notifications (
 id uuid primary key default gen_random_uuid(),
 recipient_id uuid not null references public.profiles(id) on delete cascade,
 actor_id uuid references public.profiles(id) on delete set null,
 kind text not null check(kind in ('follow','like','comment','mention','message')),
 post_id uuid references public.posts(id) on delete cascade,
 comment_id uuid references public.comments(id) on delete cascade,
 conversation_id uuid references public.conversations(id) on delete cascade,
 read_at timestamptz,
 created_at timestamptz not null default now()
);
create table if not exists public.user_blocks (
 blocker_id uuid not null references public.profiles(id) on delete cascade,
 blocked_id uuid not null references public.profiles(id) on delete cascade,
 created_at timestamptz not null default now(),
 primary key(blocker_id,blocked_id),
 check(blocker_id <> blocked_id)
);
create table if not exists public.content_reports (
 id uuid primary key default gen_random_uuid(),
 reporter_id uuid not null references public.profiles(id) on delete cascade,
 post_id uuid references public.posts(id) on delete cascade,
 comment_id uuid references public.comments(id) on delete cascade,
 reported_user_id uuid references public.profiles(id) on delete cascade,
 reason text not null check(reason in ('spam','harassment','inappropriate','impersonation','other')),
 details text not null default '' check(char_length(details) <= 1000),
 status text not null default 'open' check(status in ('open','reviewing','resolved','dismissed')),
 created_at timestamptz not null default now(),
 check(post_id is not null or comment_id is not null or reported_user_id is not null)
);

create index if not exists posts_created_idx on public.posts(created_at desc);
create index if not exists posts_author_created_idx on public.posts(author_id,created_at desc);
create index if not exists comments_post_created_idx on public.comments(post_id,created_at);
create index if not exists follows_following_idx on public.follows(following_id);
create index if not exists messages_conversation_created_idx on public.messages(conversation_id,created_at desc);
create index if not exists notifications_recipient_created_idx on public.notifications(recipient_id,created_at desc);

-- Profile rows are provisioned at signup; metadata is used only as display data.
create or replace function public.create_vybe_profile()
returns trigger language plpgsql security definer set search_path = ''
as $$
declare uname text; display text;
begin
 uname := lower(coalesce(new.raw_user_meta_data ->> 'username','user_' || left(replace(new.id::text,'-',''),16)));
 uname := regexp_replace(uname,'[^a-z0-9_]','','g');
 uname := left(uname,24);
 if char_length(uname) < 3 then uname := 'user_' || left(replace(new.id::text,'-',''),12); end if;
 display := left(coalesce(nullif(trim(new.raw_user_meta_data ->> 'display_name'),''),'New VYBE member'),60);
 insert into public.profiles(id,username,display_name) values(new.id,uname,display)
 on conflict(id) do nothing;
 return new;
end;
$$;
revoke all on function public.create_vybe_profile() from public,anon,authenticated;
drop trigger if exists on_vybe_user_created on auth.users;
create trigger on_vybe_user_created after insert on auth.users
for each row execute procedure public.create_vybe_profile();

-- Non-exposed helpers avoid recursive conversation/member RLS policy evaluation.
create schema if not exists private;
revoke all on schema private from public,anon;
grant usage on schema private to authenticated;
create or replace function private.vybe_is_member(cid uuid)
returns boolean language sql stable security definer set search_path = ''
as $$ select exists(select 1 from public.conversation_members m where m.conversation_id=cid and m.user_id=(select auth.uid())); $$;
create or replace function private.vybe_is_creator(cid uuid)
returns boolean language sql stable security definer set search_path = ''
as $$ select exists(select 1 from public.conversations c where c.id=cid and c.created_by=(select auth.uid())); $$;
revoke all on function private.vybe_is_member(uuid) from public,anon;
revoke all on function private.vybe_is_creator(uuid) from public,anon;
grant execute on function private.vybe_is_member(uuid) to authenticated;
grant execute on function private.vybe_is_creator(uuid) to authenticated;

alter table public.profiles enable row level security;
alter table public.posts enable row level security;
alter table public.post_likes enable row level security;
alter table public.comments enable row level security;
alter table public.follows enable row level security;
alter table public.bookmarks enable row level security;
alter table public.conversations enable row level security;
alter table public.conversation_members enable row level security;
alter table public.messages enable row level security;
alter table public.notifications enable row level security;
alter table public.user_blocks enable row level security;
alter table public.content_reports enable row level security;

create policy profiles_read on public.profiles for select to authenticated using(true);
create policy profiles_update_self on public.profiles for update to authenticated using(id=(select auth.uid())) with check(id=(select auth.uid()));
create policy posts_read on public.posts for select to authenticated using(
 visibility='public' or author_id=(select auth.uid()) or
 (visibility='followers' and exists(select 1 from public.follows f where f.follower_id=(select auth.uid()) and f.following_id=author_id))
);
create policy posts_insert_self on public.posts for insert to authenticated with check(author_id=(select auth.uid()));
create policy posts_update_self on public.posts for update to authenticated using(author_id=(select auth.uid())) with check(author_id=(select auth.uid()));
create policy posts_delete_self on public.posts for delete to authenticated using(author_id=(select auth.uid()));
create policy likes_read on public.post_likes for select to authenticated using(true);
create policy likes_insert_self on public.post_likes for insert to authenticated with check(user_id=(select auth.uid()));
create policy likes_delete_self on public.post_likes for delete to authenticated using(user_id=(select auth.uid()));
create policy comments_read on public.comments for select to authenticated using(true);
create policy comments_insert_self on public.comments for insert to authenticated with check(author_id=(select auth.uid()));
create policy comments_update_self on public.comments for update to authenticated using(author_id=(select auth.uid())) with check(author_id=(select auth.uid()));
create policy comments_delete_self on public.comments for delete to authenticated using(author_id=(select auth.uid()));
create policy follows_read on public.follows for select to authenticated using(true);
create policy follows_insert_self on public.follows for insert to authenticated with check(follower_id=(select auth.uid()));
create policy follows_delete_self on public.follows for delete to authenticated using(follower_id=(select auth.uid()));
create policy bookmarks_read_self on public.bookmarks for select to authenticated using(user_id=(select auth.uid()));
create policy bookmarks_insert_self on public.bookmarks for insert to authenticated with check(user_id=(select auth.uid()));
create policy bookmarks_delete_self on public.bookmarks for delete to authenticated using(user_id=(select auth.uid()));

create policy conversations_read_member on public.conversations for select to authenticated using(private.vybe_is_member(id));
create policy conversations_insert_creator on public.conversations for insert to authenticated with check(created_by=(select auth.uid()));
create policy conversations_update_creator on public.conversations for update to authenticated using(created_by=(select auth.uid())) with check(created_by=(select auth.uid()));
create policy members_read_self_or_creator on public.conversation_members for select to authenticated using(user_id=(select auth.uid()) or private.vybe_is_creator(conversation_id));
create policy members_insert_self_or_creator on public.conversation_members for insert to authenticated with check(user_id=(select auth.uid()) or private.vybe_is_creator(conversation_id));
create policy members_update_self on public.conversation_members for update to authenticated using(user_id=(select auth.uid())) with check(user_id=(select auth.uid()));
create policy members_delete_self_or_creator on public.conversation_members for delete to authenticated using(user_id=(select auth.uid()) or private.vybe_is_creator(conversation_id));
create policy messages_read_member on public.messages for select to authenticated using(private.vybe_is_member(conversation_id));
create policy messages_insert_member on public.messages for insert to authenticated with check(sender_id=(select auth.uid()) and private.vybe_is_member(conversation_id));
create policy messages_update_sender on public.messages for update to authenticated using(sender_id=(select auth.uid())) with check(sender_id=(select auth.uid()));
create policy messages_delete_sender on public.messages for delete to authenticated using(sender_id=(select auth.uid()));
create policy notifications_read_self on public.notifications for select to authenticated using(recipient_id=(select auth.uid()));
create policy notifications_update_self on public.notifications for update to authenticated using(recipient_id=(select auth.uid())) with check(recipient_id=(select auth.uid()));
create policy blocks_read_self on public.user_blocks for select to authenticated using(blocker_id=(select auth.uid()));
create policy blocks_insert_self on public.user_blocks for insert to authenticated with check(blocker_id=(select auth.uid()));
create policy blocks_delete_self on public.user_blocks for delete to authenticated using(blocker_id=(select auth.uid()));
create policy reports_insert_self on public.content_reports for insert to authenticated with check(reporter_id=(select auth.uid()));
create policy reports_read_self on public.content_reports for select to authenticated using(reporter_id=(select auth.uid()));

-- Explicit grants: newer projects may not expose new public tables automatically.
grant usage on schema public to authenticated;
grant select,update on public.profiles to authenticated;
grant select,insert,update,delete on public.posts,public.comments to authenticated;
grant select,insert,delete on public.post_likes,public.follows,public.bookmarks,public.user_blocks to authenticated;
grant select,insert,update,delete on public.conversations,public.conversation_members,public.messages to authenticated;
grant select,update on public.notifications to authenticated;
grant select,insert on public.content_reports to authenticated;

insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values
 ('vybe-avatars','vybe-avatars',true,5242880,array['image/jpeg','image/png','image/webp']),
 ('vybe-post-media','vybe-post-media',true,52428800,array['image/jpeg','image/png','image/webp','video/mp4','video/webm']),
 ('vybe-chat-media','vybe-chat-media',false,20971520,array['image/jpeg','image/png','image/webp','video/mp4','audio/mpeg','audio/mp4','audio/ogg'])
on conflict(id) do update set public=excluded.public,file_size_limit=excluded.file_size_limit,allowed_mime_types=excluded.allowed_mime_types;
create policy vybe_public_media_read on storage.objects for select to authenticated using(bucket_id in ('vybe-avatars','vybe-post-media'));
create policy vybe_public_media_insert_own on storage.objects for insert to authenticated with check(bucket_id in ('vybe-avatars','vybe-post-media') and (storage.foldername(name))[1]=(select auth.uid())::text);
create policy vybe_public_media_update_own on storage.objects for update to authenticated using(bucket_id in ('vybe-avatars','vybe-post-media') and (storage.foldername(name))[1]=(select auth.uid())::text) with check(bucket_id in ('vybe-avatars','vybe-post-media') and (storage.foldername(name))[1]=(select auth.uid())::text);
create policy vybe_public_media_delete_own on storage.objects for delete to authenticated using(bucket_id in ('vybe-avatars','vybe-post-media') and (storage.foldername(name))[1]=(select auth.uid())::text);
create policy vybe_chat_media_read_member on storage.objects for select to authenticated using(bucket_id='vybe-chat-media' and private.vybe_is_member(((storage.foldername(name))[1])::uuid));
create policy vybe_chat_media_insert_member on storage.objects for insert to authenticated with check(bucket_id='vybe-chat-media' and (storage.foldername(name))[2]=(select auth.uid())::text and private.vybe_is_member(((storage.foldername(name))[1])::uuid));
