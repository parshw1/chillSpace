import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import 'home_providers.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _query = '';

  void _soon(String feature) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text('$feature is coming soon')));

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 12),
        child: Text(text,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      );

  Widget _tile(String emoji, String label, VoidCallback onTap,
          [String? subtitle]) =>
      Card(
        color: AppColors.surface,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 26)),
                const SizedBox(height: 6),
                Text(label, textAlign: TextAlign.center),
                if (subtitle != null)
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.muted)),
              ],
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final rooms = ref.watch(popularRoomsProvider);
    final users = ref.watch(activeUsersProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text('chillSpace',
            style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            icon: const Icon(Icons.notifications_none),
            onPressed: () => _soon('Notifications'),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                onChanged: (v) => setState(() => _query = v.toLowerCase()),
                decoration: InputDecoration(
                  hintText: 'Search rooms...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _RandomChatCard(onTap: () => _soon('Random chat')),
              _title('Popular Rooms'),
              rooms.when(
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => TextButton(
                  onPressed: () => ref.invalidate(popularRoomsProvider),
                  child: const Text("Couldn't load rooms. Retry"),
                ),
                data: (list) {
                  final found = list
                      .where((r) => r.name.toLowerCase().contains(_query))
                      .toList();
                  if (found.isEmpty) return const Text('No rooms found');
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final r in found)
                          SizedBox(
                            width: 112,
                            child: _tile(r.emoji, r.name,
                                () => context.go('/rooms'),
                                '${r.online} online'),
                          ),
                      ],
                    ),
                  );
                },
              ),
              _title('Quick Actions'),
              Row(
                children: [
                  Expanded(
                      child: _tile(
                          '👥', 'Join Room', () => context.go('/rooms'))),
                  Expanded(
                      child:
                          _tile('⚡', 'Start Chat', () => _soon('Chat'))),
                  Expanded(
                      child: _tile('🎥', 'Go Live', () => _soon('Go Live'))),
                ],
              ),
              _title('Active Now'),
              users.when(
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text("Couldn't load users"),
                data: (list) => Wrap(
                  spacing: 16,
                  children: [
                    for (final u in list)
                      Column(
                        children: [
                          Badge(
                            backgroundColor: Colors.greenAccent,
                            smallSize: 12,
                            child: CircleAvatar(
                              radius: 24,
                              backgroundColor: AppColors.surface,
                              child: Text(u.avatar,
                                  style: const TextStyle(fontSize: 22)),
                            ),
                          ),
                          Text(u.name, style: const TextStyle(fontSize: 11)),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RandomChatCard extends StatelessWidget {
  const _RandomChatCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: still ? 1 : 0, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
      builder: (_, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
            offset: Offset(0, 20 * (1 - t)), child: child),
      ),
      child: Material(
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                colors: [Color(0xFF5B21B6), AppColors.primary]),
          ),
          child: InkWell(
            onTap: onTap,
            child: const ListTile(
              contentPadding: EdgeInsets.all(20),
              title: Text('Start a random chat',
                  style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('Talk to someone new!'),
              trailing: Text('👻', style: TextStyle(fontSize: 48)),
            ),
          ),
        ),
      ),
    );
  }
}