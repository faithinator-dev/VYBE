import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/vybe_theme.dart';
import 'feed_controller.dart';
import 'widgets/post_card.dart';

class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(feedProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('VYBE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2.4)),
        actions: [
          IconButton(onPressed: () => context.go('/inbox'), icon: const Icon(Icons.mark_chat_unread_outlined)),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF211A39), Color(0xFF171A27)]),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: VybeColors.line),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('YOUR SPACE. YOUR PEOPLE.', style: TextStyle(color: VybeColors.violet, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                const SizedBox(height: 8),
                Text('What’s your vibe today?', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Row(children: [
                  const CircleAvatar(backgroundColor: VybeColors.elevated, child: Text('FT')),
                  const SizedBox(width: 10),
                  Expanded(child: GestureDetector(
                    onTap: () => context.go('/compose'),
                    child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13), decoration: BoxDecoration(color: VybeColors.background.withValues(alpha: .7), borderRadius: BorderRadius.circular(15)), child: const Text('Share something with the world…', style: TextStyle(color: VybeColors.muted, fontSize: 13))),
                  )),
                  IconButton(onPressed: () => context.go('/compose'), icon: const Icon(Icons.add_circle, color: VybeColors.violet)),
                ]),
              ]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(children: [
              Text('Your feed', style: Theme.of(context).textTheme.headlineMedium),
              const Spacer(),
              const Icon(Icons.tune_rounded, color: VybeColors.muted, size: 19),
            ]),
          ),
          const SizedBox(height: 8),
          for (final post in posts) PostCard(post: post),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
