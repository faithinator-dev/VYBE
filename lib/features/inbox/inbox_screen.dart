import 'package:flutter/material.dart';
import '../../core/theme/vybe_theme.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Messages'), actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.edit_square))]),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search messages')),
      const SizedBox(height: 20),
      Text('RECENT CONVERSATIONS', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: VybeColors.muted, letterSpacing: 1.2)),
      const SizedBox(height: 10),
      const _Conversation(initials: 'AO', name: 'Amara Okafor', message: 'That sounds like a great idea!', time: '2m', online: true, unread: true),
      const _Conversation(initials: 'DJ', name: 'Daniel James', message: 'Sent you a project update', time: '18m', online: true),
      const _Conversation(initials: 'NW', name: 'Nia Williams', message: 'Are you joining the community call?', time: '1h'),
      const _Conversation(initials: 'MK', name: 'Maya K.', message: 'Thanks for the feedback ✨', time: '3h'),
      const SizedBox(height: 18),
      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: VybeColors.surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: VybeColors.line)), child: const Row(children: [Icon(Icons.lock_outline, color: VybeColors.violet), SizedBox(width: 12), Expanded(child: Text('Private conversations belong to you. Message encryption and live delivery will be added with the messaging backend.', style: TextStyle(color: VybeColors.muted, fontSize: 12, height: 1.4)))])),
    ]),
  );
}

class _Conversation extends StatelessWidget {
  const _Conversation({required this.initials, required this.name, required this.message, required this.time, this.online = false, this.unread = false});
  final String initials, name, message, time;
  final bool online, unread;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(vertical: 5),
    leading: Stack(children: [
      CircleAvatar(radius: 24, backgroundColor: VybeColors.elevated, child: Text(initials)),
      if (online) Positioned(right: 0, bottom: 0, child: Container(width: 11, height: 11, decoration: BoxDecoration(color: VybeColors.mint, shape: BoxShape.circle, border: Border.all(color: VybeColors.background, width: 2)))),
    ]),
    title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
    subtitle: Text(message, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: unread ? VybeColors.text : VybeColors.muted, fontSize: 12)),
    trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(time, style: const TextStyle(color: VybeColors.muted, fontSize: 10)), if (unread) Container(margin: const EdgeInsets.only(top: 6), width: 7, height: 7, decoration: const BoxDecoration(color: VybeColors.violet, shape: BoxShape.circle))]),
  );
}
