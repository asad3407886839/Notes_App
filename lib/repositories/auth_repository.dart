import '../services/firebase_service.dart';

class AuthRepository {
  final FirebaseService _service = FirebaseService();

  Future<void> login(String email, String password) => _service.login(email, password);
  Future<void> register(String email, String password) => _service.register(email, password);
  Future<void> logout() => _service.logout();
}
