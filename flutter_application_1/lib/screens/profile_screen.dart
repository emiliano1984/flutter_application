import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../utils/preferences_utils.dart';
import '../models/form_data.dart';


/// Pantalla de perfil de usuario con edición de avatar y datos.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}


class _ProfileScreenState extends State<ProfileScreen> {
  FormData _data = const FormData(name: '', email: '', phone: '');
  String _avatarPath = '';
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final form = PreferencesUtils.getFormData();
    setState(() {
      _data = FormData(
        name: form['name'] ?? '',
        email: form['email'] ?? '',
        phone: form['phone'] ?? '',
      );
      _avatarPath = PreferencesUtils.getAvatarPath();
    });
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(source: source, imageQuality: 80);
      if (file == null) return;
      await PreferencesUtils.saveAvatarPath(file.path);
      setState(() {
        _avatarPath = file.path;
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Avatar actualizado')));
    } catch (e) {
      // ignore errors for now
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            color: Theme.of(context).colorScheme.surface,
            child: ListTile(
              leading: CircleAvatar(
                radius: 28,
                backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                child: _avatarPath.isNotEmpty
                    ? ClipOval(child: Image.file(File(_avatarPath), width: 48, height: 48, fit: BoxFit.cover))
                    : Icon(Icons.person, size: 28, color: Theme.of(context).colorScheme.primary),
              ),
              title: Text(_data.name.isNotEmpty ? _data.name : 'Usuario', style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(_data.email, style: Theme.of(context).textTheme.bodyMedium),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.photo_camera, color: Theme.of(context).colorScheme.secondary),
                    onPressed: () async {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) => SafeArea(
                          child: Wrap(
                            children: [
                              ListTile(
                                leading: Icon(Icons.photo_library, color: Theme.of(context).colorScheme.primary),
                                title: const Text('Galería'),
                                onTap: () {
                                  Navigator.of(context).pop();
                                  _pickImage(ImageSource.gallery);
                                },
                              ),
                              ListTile(
                                leading: Icon(Icons.camera_alt, color: Theme.of(context).colorScheme.primary),
                                title: const Text('Cámara'),
                                onTap: () {
                                  Navigator.of(context).pop();
                                  _pickImage(ImageSource.camera);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete_forever, color: Theme.of(context).colorScheme.error),
                    tooltip: 'Eliminar avatar',
                    onPressed: () async {
                      final should = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Eliminar avatar'),
                          content: const Text('¿Desea eliminar su avatar?'),
                          actions: [
                            TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancelar')),
                            TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Eliminar')),
                          ],
                        ),
                      );
                      if (should == true) {
                        await PreferencesUtils.removeAvatarPath();
                        setState(() => _avatarPath = '');
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('Avatar eliminado'),
                            backgroundColor: Theme.of(context).colorScheme.error,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Theme.of(context).colorScheme.surface,
            child: ListTile(
              leading: Icon(Icons.phone, color: Theme.of(context).colorScheme.primary),
              title: const Text('Teléfono'),
              subtitle: Text(_data.phone, style: Theme.of(context).textTheme.bodyMedium),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () async {
              await PreferencesUtils.saveFormData('Nuevo nombre', 'nuevo@example.com', '');
              _loadData();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Perfil actualizado'),
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
            icon: Icon(Icons.edit, color: Theme.of(context).colorScheme.onSecondary),
            label: const Text('Editar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              foregroundColor: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
