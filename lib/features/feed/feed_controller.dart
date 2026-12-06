import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/post.dart';

final feedProvider = NotifierProvider<FeedController, List<Post>>(FeedController.new);

class FeedController extends Notifier<List<Post>> {
  @override
  List<Post> build() => const [
    Post(id: 'p1', name: 'Amara Okafor', handle: '@amara.builds', initials: 'AO', time: '12 min', text: 'The best products do not shout for attention. They make the next step feel obvious. What is one app that gets this right?', likes: 284, comments: 32, reposts: 18, verified: true, accent: 0, tag: 'DESIGN'),
    Post(id: 'p2', name: 'Daniel James', handle: '@dan.codes', initials: 'DJ', time: '38 min', text: 'Shipping a small improvement every day has changed how I think about building software. Momentum is a feature.', likes: 156, comments: 21, reposts: 9, accent: 1),
    Post(id: 'p3', name: 'Nia Williams', handle: '@niawrites', initials: 'NW', time: '1 hr', text: 'A reminder for the creative people: your first version is allowed to be a little awkward. Make it real, then make it better.', likes: 902, comments: 64, reposts: 77, verified: true, accent: 2, tag: 'CREATORS'),
  ];

  void toggleLike(String id) {
    state = [for (final p in state) if (p.id == id) p.copyWith(liked: !p.liked, likes: p.likes + (p.liked ? -1 : 1)) else p];
  }

  void toggleBookmark(String id) {
    state = [for (final p in state) if (p.id == id) p.copyWith(bookmarked: !p.bookmarked) else p];
  }

  void addPost(String text) {
    final value = text.trim();
    if (value.isEmpty) return;
    final post = Post(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: 'Faith Tolu',
      handle: '@codebyfaith',
      initials: 'FT',
      time: 'now',
      text: value,
      likes: 0,
      comments: 0,
      reposts: 0,
      accent: 0,
    );
    state = [post, ...state];
  }
}
