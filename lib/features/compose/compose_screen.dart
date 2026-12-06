import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/vybe_theme.dart';
import '../feed/feed_controller.dart';

class ComposeScreen extends ConsumerStatefulWidget {
  const ComposeScreen({super.key});
  @override
  ConsumerState<ComposeScreen> createState() => _ComposeScreenState();
}

class _ComposeScreenState extends ConsumerState<ComposeScreen> {
  final _controller = TextEditingController();
  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  void _publish() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    ref.read(feedProvider.notifier).addPost(text);
    context.go('/');
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Your post is live in the demo feed.')));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(leading: IconButton(onPressed: () => context.go('/'), icon: const Icon(Icons.close)), title: const Text('Create a post'), actions: [TextButton(onPressed: _publish, child: const Text('PUBLISH'))]),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: const [CircleAvatar(backgroundColor: VybeColors.elevated, child: Text('FT')), SizedBox(width: 12), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Faith Tolu', style: TextStyle(fontWeight: FontWeight.w700)), Text('@codebyfaith', style: TextStyle(color: VybeColors.muted, fontSize: 12))])]),
        const SizedBox(height: 22),
        Expanded(child: TextField(controller: _controller, autofocus: true, maxLength: 500, maxLines: null, expands: true, textAlignVertical: TextAlignVertical.top, decoration: const InputDecoration(hintText: 'What would you like to share?', border: InputBorder.none, filled: false, counterStyle: TextStyle(color: VybeColors.muted)), style: const TextStyle(fontSize: 18, height: 1.5))),
        const Divider(color: VybeColors.line),
        Row(children: const [Icon(Icons.image_outlined, color: VybeColors.muted), SizedBox(width: 8), Text('Media uploads arrive with backend integration.', style: TextStyle(color: VybeColors.muted, fontSize: 11))]),
      ]),
    ),
  );
}
