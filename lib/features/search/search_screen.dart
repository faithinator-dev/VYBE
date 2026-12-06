import 'package:flutter/material.dart';
import '../../core/theme/vybe_theme.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Explore')),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search people, topics and posts')),
      const SizedBox(height: 26),
      Text('Trending conversations', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 14),
      const _Topic(number: '01', title: '#BuildInPublic', subtitle: '2,840 posts · Technology', color: VybeColors.violet),
      const _Topic(number: '02', title: 'Flutter community', subtitle: '1,206 posts · Development', color: VybeColors.mint),
      const _Topic(number: '03', title: 'Creator economy', subtitle: 'Trending · Culture', color: VybeColors.coral),
      const _Topic(number: '04', title: '#DesignSystems', subtitle: '864 posts · Design', color: VybeColors.violet),
      const SizedBox(height: 24),
      Text('People to discover', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 14),
      const _Person(initials: 'MK', name: 'Maya K.', handle: '@mayamakes', description: 'Product designer'),
      const _Person(initials: 'JO', name: 'Jude O.', handle: '@jude.builds', description: 'Indie developer'),
      const _Person(initials: 'SA', name: 'Seyi A.', handle: '@seyi.creates', description: 'Digital creator'),
    ]),
  );
}

class _Topic extends StatelessWidget {
  const _Topic({required this.number, required this.title, required this.subtitle, required this.color});
  final String number, title, subtitle;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: VybeColors.surface, borderRadius: BorderRadius.circular(17), border: Border.all(color: VybeColors.line)),
    child: Row(children: [
      Text(number, style: TextStyle(color: color, fontWeight: FontWeight.w900)),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: VybeColors.muted, fontSize: 11))])),
      const Icon(Icons.arrow_outward_rounded, color: VybeColors.muted, size: 17),
    ]),
  );
}

class _Person extends StatelessWidget {
  const _Person({required this.initials, required this.name, required this.handle, required this.description});
  final String initials, name, handle, description;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: CircleAvatar(backgroundColor: VybeColors.elevated, child: Text(initials)),
    title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
    subtitle: Text('$handle · $description', style: const TextStyle(color: VybeColors.muted, fontSize: 11)),
    trailing: OutlinedButton(onPressed: () {}, child: const Text('Follow')),
  );
}
