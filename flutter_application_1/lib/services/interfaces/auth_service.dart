abstract class AuthenticationService {
  Future<bool> authenticate(String username, String password);
  Future<void> logout();
  Future<bool> isAuthenticated();
  
  // Opcional: métodos para gestión de tokens/sesión
  Future<String?> getToken();
  Future<void> clearSession();
}