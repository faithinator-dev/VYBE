import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/post.dart';
import '../../../core/theme/vybe_theme.dart';
import '../feed_controller.dart';

class PostCard extends ConsumerWidget {
  const PostCard({super.key, required this.post});
  final Post post;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accents = [VybeColors.violet, VybeColors.coral, VybeColors.mint];
    final accent = accents[post.accent % accents.length];
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 8, 18, 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: VybeColors.surface, borderRadius: BorderRadius.circular(21), border: Border.all(color: VybeColors.line.withValues(alpha: .8))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(radius: 21, backgroundColor: accent.withValues(alpha: .16), child: Text(post.initials, style: TextStyle(color: accent, fontWeight: FontWeight.w800, fontSize: 12))),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Flexible(child: Text(post.name, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13))),
              if (post.verified) ...[const SizedBox(width: 4), const Icon(Icons.verified_rounded, size: 14, color: VybeColors.violet)],
            ]),
            Text('${post.handle} · ${post.time}', style: const TextStyle(color: VybeColors.muted, fontSize: 11)),
          ])),
          const Icon(Icons.more_horiz, color: VybeColors.muted),
        ]),
        if (post.tag != null) ...[
          const SizedBox(height: 14),
          Text(post.tag!, style: TextStyle(color: accent, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        ],
        const SizedBox(height: 12),
        Text(post.text, style: const TextStyle(fontSize: 14, height: 1.55, color: VybeColors.text)),
        const SizedBox(height: 16),
        const Divider(height: 1, color: VybeColors.line),
        const SizedBox(height: 8),
        Row(children: [
          _Action(icon: post.liked ? Icons.favorite_rounded : Icons.favorite_border_rounded, label: '${post.likes}', color: post.liked ? VybeColors.coral : VybeColors.muted, onTap: () => ref.read(feedProvider.notifier).toggleLike(post.id)),
          _Action(icon: Icons.mode_comment_outlined, label: '${post.comments}', onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Comments are coming in the next build.')))),
          _Action(icon: Icons.repeat_rounded, label: '${post.reposts}', onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Repost added to your activity.')))),
          const Spacer(),
          IconButton(onPressed: () => ref.read(feedProvider.notifier).toggleBookmark(post.id), icon: Icon(post.bookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, color: post.bookmarked ? VybeColors.violet : VybeColors.muted, size: 19)),
        ]),
      ]),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({required this.icon, required this.label, required this.onTap, this.color = VybeColors.muted});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 22),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(10), child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(children: [Icon(icon, size: 17, color: color), const SizedBox(width: 6), Text(label, style: TextStyle(color: color, fontSize: 11))]),
    )),
  );
}
