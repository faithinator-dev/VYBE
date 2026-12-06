import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/vybe_theme.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.location, required this.child});
  final String location;
  final Widget child;

  static const _items = [
    (Icons.grid_view_rounded, 'Home', '/'),
    (Icons.search_rounded, 'Explore', '/search'),
    (Icons.add_box_outlined, 'Create', '/compose'),
    (Icons.chat_bubble_outline_rounded, 'Messages', '/inbox'),
    (Icons.person_outline_rounded, 'Profile', '/profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 760;
    if (wide) {
      return Scaffold(
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Row(children: [
              SizedBox(width: 220, child: _navigation(context, true)),
              const VerticalDivider(width: 1, color: VybeColors.line),
              Expanded(child: child),
              const SizedBox(width: 210, child: _RightRail()),
            ]),
          ),
        ),
      );
    }
    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(color: VybeColors.background, border: Border(top: BorderSide(color: VybeColors.line))),
        child: SafeArea(child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: _items.map((item) {
            final selected = location == item.$3;
            return IconButton(
              tooltip: item.$2,
              onPressed: () => context.go(item.$3),
              icon: Icon(item.$1, color: selected ? VybeColors.violet : VybeColors.muted, size: 23),
            );
          }).toList(),
        )),
      ),
    );
  }

  Widget _navigation(BuildContext context, bool expanded) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 28, 14, 20),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(width: 34, height: 34, decoration: BoxDecoration(gradient: const LinearGradient(colors: [VybeColors.violet, VybeColors.coral]), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.bolt_rounded, color: Colors.white)),
        const SizedBox(width: 10),
        Text('VYBE', style: Theme.of(context).textTheme.titleLarge?.copyWith(letterSpacing: 2.2, fontWeight: FontWeight.w900)),
      ]),
      const SizedBox(height: 42),
      ..._items.map((item) {
        final selected = location == item.$3;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            selected: selected,
            selectedTileColor: VybeColors.elevated,
            leading: Icon(item.$1, color: selected ? VybeColors.violet : VybeColors.muted),
            title: Text(item.$2, style: TextStyle(color: selected ? VybeColors.text : VybeColors.muted, fontWeight: selected ? FontWeight.w700 : FontWeight.w500)),
            onTap: () => context.go(item.$3),
          ),
        );
      }),
      const Spacer(),
      const Divider(color: VybeColors.line),
      const ListTile(leading: CircleAvatar(backgroundColor: VybeColors.elevated, child: Text('FT')), title: Text('Faith Tolu'), subtitle: Text('@codebyfaith', style: TextStyle(color: VybeColors.muted, fontSize: 12))),
    ]),
  );
}

class _RightRail extends StatelessWidget {
  const _RightRail();
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 30, 12, 16),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search VYBE')),
      const SizedBox(height: 24),
      Text('WHAT’S HAPPENING', style: Theme.of(context).textTheme.labelLarge?.copyWith(letterSpacing: 1.1, color: VybeColors.muted)),
      const SizedBox(height: 14),
      const _Trend(title: '#BuildInPublic', detail: '2,840 posts'),
      const _Trend(title: 'Flutter 4', detail: '1,206 posts'),
      const _Trend(title: 'Creator Economy', detail: 'Trending in Tech'),
      const Spacer(),
      const Text('About  ·  Guidelines  ·  Privacy', style: TextStyle(color: VybeColors.muted, fontSize: 11)),
      const SizedBox(height: 8),
      const Text('© 2026 VYBE', style: TextStyle(color: VybeColors.muted, fontSize: 11)),
    ]),
  );
}

class _Trend extends StatelessWidget {
  const _Trend({required this.title, required this.detail});
  final String title;
  final String detail;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      const SizedBox(height: 3),
      Text(detail, style: const TextStyle(color: VybeColors.muted, fontSize: 12)),
    ]),
  );
}
