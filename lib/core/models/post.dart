class Post {
  const Post({
    required this.id,
    required this.name,
    required this.handle,
    required this.initials,
    required this.time,
    required this.text,
    required this.likes,
    required this.comments,
    required this.reposts,
    this.liked = false,
    this.bookmarked = false,
    this.verified = false,
    this.accent = 0,
    this.tag,
  });

  final String id;
  final String name;
  final String handle;
  final String initials;
  final String time;
  final String text;
  final int likes;
  final int comments;
  final int reposts;
  final bool liked;
  final bool bookmarked;
  final bool verified;
  final int accent;
  final String? tag;

  Post copyWith({int? likes, bool? liked, bool? bookmarked, int? comments, int? reposts}) {
    return Post(
      id: id, name: name, handle: handle, initials: initials, time: time,
      text: text, likes: likes ?? this.likes, comments: comments ?? this.comments,
      reposts: reposts ?? this.reposts, liked: liked ?? this.liked,
      bookmarked: bookmarked ?? this.bookmarked, verified: verified, accent: accent, tag: tag,
    );
  }
}
