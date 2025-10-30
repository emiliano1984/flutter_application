import '../widgets/common/logout_dialog.dart';
import 'package:flutter/material.dart';
import '../utils/preferences_utils.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import '../widgets/forms/user_form.dart';

class HomeScreenV2 extends StatefulWidget {
  const HomeScreenV2({super.key});

  @override
  State<HomeScreenV2> createState() => _HomeScreenV2State();
}

class _HomeScreenV2State extends State<HomeScreenV2> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadFormData();
  }

  void _loadFormData() {
    final formData = PreferencesUtils.getFormData();
    _nameController.text = formData['name'] ?? '';
    _emailController.text = formData['email'] ?? '';
    _phoneController.text = formData['phone'] ?? '';
  }

  Future<void> _saveForm() async {
    if (_formKey.currentState!.validate()) {
      await PreferencesUtils.saveFormData(
        _nameController.text,
        _emailController.text,
        _phoneController.text,
      );

      if (!mounted) return;

      // Mostrar confirmación y navegar a la pantalla de resultado
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: const Text('Datos guardados exitosamente'),
          backgroundColor: Theme.of(context).colorScheme.secondary,
        ),
      );

      // Esperar un momento para que el SnackBar sea visible y luego navegar
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted) return;
      Navigator.pushNamed(context, '/formResult');
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => LogoutDialog(
        onConfirm: () async {
          await PreferencesUtils.logout();
          if (!mounted) return;
          Navigator.pushReplacementNamed(context, '/login');
        },
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildFormCard() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: UserForm(
            formKey: _formKey,
            nameController: _nameController,
            emailController: _emailController,
            phoneController: _phoneController,
            onSave: _saveForm,
            onClear: () {
              _formKey.currentState?.reset();
              _nameController.clear();
              _emailController.clear();
              _phoneController.clear();
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final username = PreferencesUtils.getUsername();
    final titles = ['Inicio', 'Perfil', 'Ajustes'];

    return Scaffold(
      appBar: AppBar(
        title: Text('${titles[_selectedIndex]} ${username.isNotEmpty ? "- $username" : ""}'),
        // El color se toma del tema global (AppBarTheme)
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _showLogoutDialog,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Theme.of(context).colorScheme.secondary.withOpacity(0.2),
                    child: Text(
                      username.isNotEmpty ? username[0].toUpperCase() : '?',
                      style: TextStyle(fontSize: 24, color: Theme.of(context).colorScheme.onPrimary),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    username,
                    style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontSize: 18),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inicio'),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Perfil'),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.folder_shared),
              title: const Text('Mis datos'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/formResult');
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configuración'),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(2);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Compartir app'),
              onTap: () {
                Navigator.pop(context);
                // placeholder: could add share functionality
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Acerca de'),
              onTap: () {
                Navigator.pop(context);
                showAboutDialog(
                  context: context,
                  applicationName: 'Emil Hernandez Carcamo',
                  applicationVersion: '1.0.0',
                  children: [const Text('Esta es una aplicacion de Prueba.')],
                );
              },
            ),
          ],
        ),
      ),
      body: Builder(
        builder: (context) {
          switch (_selectedIndex) {
            case 1:
              return ProfileScreen();
            case 2:
              return SettingsScreen();
            default:
              return SingleChildScrollView(child: _buildFormCard());
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_selectedIndex == 0) {
            // quick action: clear fields
            _formKey.currentState?.reset();
            _nameController.clear();
            _emailController.clear();
            _phoneController.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Formulario limpiado'),
                backgroundColor: Theme.of(context).colorScheme.secondary,
              ),
            );
          } else if (_selectedIndex == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
          } else {
            Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsScreen()));
          }
        },
        child: Icon(Icons.flash_on, color: Theme.of(context).colorScheme.onSecondary),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Ajustes'),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
