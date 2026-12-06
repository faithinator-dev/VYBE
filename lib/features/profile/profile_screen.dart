import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/supabase/vybe_supabase.dart';
import '../auth/auth_repository.dart';
import '../../core/theme/vybe_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Profile'),
      actions: [
        if (VybeSupabase.isConfigured)
          IconButton(
            tooltip: 'Sign out',
            onPressed: () async {
              await AuthRepository().signOut();
              if (context.mounted) context.go('/auth');
            },
            icon: const Icon(Icons.logout_rounded),
          )
        else
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz)),
      ],
    ),
    body: ListView(children: [
      Container(height: 120, decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF5943A4), Color(0xFF25203B), Color(0xFF1B2433)]))),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Transform.translate(offset: const Offset(0, -34), child: const CircleAvatar(radius: 39, backgroundColor: VybeColors.background, child: CircleAvatar(radius: 35, backgroundColor: VybeColors.elevated, child: Text('FT', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: VybeColors.violet))))),
          Transform.translate(offset: const Offset(0, -24), child: Row(children: [const Spacer(), OutlinedButton(onPressed: () {}, child: const Text('Edit profile'))])),
          const Text('Faith Tolu', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
          const SizedBox(height: 3),
          const Text('@codebyfaith', style: TextStyle(color: VybeColors.muted, fontSize: 13)),
          const SizedBox(height: 12),
          const Text('Building useful things with code. Flutter • Dart • Backend engineering.', style: TextStyle(height: 1.5)),
          const SizedBox(height: 12),
          const Row(children: [Icon(Icons.location_on_outlined, size: 15, color: VybeColors.muted), SizedBox(width: 4), Text('Ogbomoso', style: TextStyle(color: VybeColors.muted, fontSize: 12)), SizedBox(width: 16), Icon(Icons.calendar_month_outlined, size: 15, color: VybeColors.muted), SizedBox(width: 4), Text('Joined recently', style: TextStyle(color: VybeColors.muted, fontSize: 12))]),
          const SizedBox(height: 18),
          const Row(children: [_Stat(value: '128', label: 'Following'), SizedBox(width: 24), _Stat(value: '2.4K', label: 'Followers'), SizedBox(width: 24), _Stat(value: '18', label: 'Posts')]),
          const SizedBox(height: 24),
          const Divider(color: VybeColors.line),
          const SizedBox(height: 14),
          Text('Your highlights', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: VybeColors.surface, borderRadius: BorderRadius.circular(17), border: Border.all(color: VybeColors.line)), child: const Row(children: [Icon(Icons.auto_awesome, color: VybeColors.violet), SizedBox(width: 12), Expanded(child: Text('Your story starts here. Share ideas, projects and moments with your community.', style: TextStyle(color: VybeColors.muted, height: 1.4, fontSize: 12)))])),
        ]),
      ),
    ]),
  );
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)), Text(label, style: const TextStyle(color: VybeColors.muted, fontSize: 11))]);
}
