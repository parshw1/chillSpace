import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    Widget item(int index, IconData icon, String label) {
      final color =
          shell.currentIndex == index ? AppColors.accent : AppColors.muted;
      return Expanded(
        child: InkWell(
          onTap: () => shell.goBranch(index,
              initialLocation: index == shell.currentIndex),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                scale: shell.currentIndex == index ? 1.15 : 1,
                duration: const Duration(milliseconds: 200),
                child: Icon(icon, color: color),
              ),
              Text(label, style: TextStyle(color: color, fontSize: 11)),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: shell,
      bottomNavigationBar: Material(
        color: AppColors.surface,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                item(0, Icons.home_rounded, 'Home'),
                item(1, Icons.groups_rounded, 'Rooms'),
                IconButton.filled(
                  tooltip: 'Create private room',
                  icon: const Icon(Icons.add),
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    showDragHandle: true,
                    builder: (_) => const SizedBox(
                      height: 200,
                      child: Center(child: Text('Private rooms come later')),
                    ),
                  ),
                ),
                item(2, Icons.chat_bubble_rounded, 'Chats'),
                item(3, Icons.person_rounded, 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
