import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/data/auth_respository.dart';

final authRepositoryProvider =
    Provider<AuthRepository>((ref) => MockAuthRepository());

final authControllerProvider =
    NotifierProvider<AuthController, AsyncValue<void>>(AuthController.new);

class AuthController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<bool> run(Future<void> Function(AuthRepository repo) action) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
        () => action(ref.read(authRepositoryProvider)));
    return !state.hasError;
  }
}

typedef Profile = ({String nickname, String avatar});

final profileProvider =
    NotifierProvider<ProfileController, Profile?>(ProfileController.new);

class ProfileController extends Notifier<Profile?> {
  @override
  Profile? build() => null;

  void save(String nickname, String avatar) =>
      state = (nickname: nickname, avatar: avatar);
}