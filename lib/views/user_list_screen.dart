import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/user_view_model.dart';
import '../models/user.dart';
import 'user_form_screen.dart';
import '../constants/app_strings.dart';

class UserListScreen extends StatelessWidget {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Observamos cambios en el ViewModel
    final viewModel = context.watch<UserViewModel>();

    return Scaffold(
      appBar: AppBar(
        // Usamos AppStrings
        title: const Text(AppStrings.userListTitle),
      ),
      body: ListView.builder(
        itemCount: viewModel.usuarios.length,
        itemBuilder: (context, index) {
          final user = viewModel.usuarios[index];
          return Card(
            child: ListTile(
              title: Text(user.nombre),
              // Usamos AppStrings
              subtitle: Text(
                '${user.genero} - ${user.activo ? AppStrings.statusActive : AppStrings.statusInactive}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Botón Editar
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () async {
                      final userActualizado = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              UserFormScreen(usuario: user, indice: index),
                        ),
                      );

                      if (userActualizado != null && userActualizado is User) {
                        viewModel.editarUsuario(index, userActualizado);
                      }
                    },
                  ),
                  // Botón Eliminar
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => viewModel.eliminarUsuario(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          // Navegamos al formulario para crear un nuevo usuario
          final nuevoUsuario = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const UserFormScreen()),
          );

          if (nuevoUsuario != null && nuevoUsuario is User) {
            viewModel.agregarUsuario(nuevoUsuario);
          }
        },
      ),
    );
  }
}
