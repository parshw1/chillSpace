import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import 'auth_providers.dart';

const minimumAge = 18;
const _avatars = ['🪐', '👻', '🦊', '🐼', '🐸', '🐱'];

class SetupScreen extends ConsumerStatefulWidget {
  const SetupScreen({super.key});

  @override
  ConsumerState<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends ConsumerState<SetupScreen> {
  final _nickname = TextEditingController();
  String _avatar = _avatars.first;
  bool _ageConfirmed = false;

  bool get _valid =>
      _ageConfirmed &&
      RegExp(r'^[a-z0-9_]{3,20}$').hasMatch(_nickname.text);

  @override
  void dispose() {
    _nickname.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create your identity')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final a in _avatars)
                    GestureDetector(
                      onTap: () => setState(() => _avatar = a),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 64,
                        height: 64,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 3,
                            color: a == _avatar
                                ? AppColors.primary
                                : Colors.transparent,
                          ),
                        ),
                        child: Text(a, style: const TextStyle(fontSize: 30)),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _nickname,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Nickname',
                  helperText: '3–20 lowercase letters, numbers or _',
                ),
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _ageConfirmed,
                onChanged: (v) => setState(() => _ageConfirmed = v ?? false),
                title: const Text('I am $minimumAge or older'),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _valid
                    ? () {
                        ref
                            .read(profileProvider.notifier)
                            .save(_nickname.text, _avatar);
                        context.go('/home');
                      }
                    : null,
                child: const Text('Enter chillSpace'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}