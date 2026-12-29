abstract class AuthRepository {
  Future<void> signInAsGuest();
  Future<void> signInWithGoogle();
  Future<void> signInWithEmail(String email, String password);
}

/// Replaced by a Supabase version later.
class MockAuthRepository implements AuthRepository {
  Future<void> _delay() => Future.delayed(const Duration(milliseconds: 800));

  @override
  Future<void> signInAsGuest() => _delay();

  @override
  Future<void> signInWithGoogle() => _delay();

  @override
  Future<void> signInWithEmail(String email, String password) => _delay();
}