class AppRoutes {
  static const String login = '/login';
  static const String home = '/home';
  static const String formResult = '/formResult';
  static const String profile = '/profile';
  static const String settings = '/settings';
  
  // Prevenir instanciación
  AppRoutes._();
  
  static final Map<String, String> titles = {
    login: 'Iniciar Sesión',
    home: 'Inicio',
    formResult: 'Resultado del Formulario',
    profile: 'Mi Perfil',
    settings: 'Ajustes',
  };
}