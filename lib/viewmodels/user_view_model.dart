import 'package:flutter/material.dart';
import '../models/user.dart';

class UserViewModel extends ChangeNotifier {
  // Lista privada de usuarios
  final List<User> _usuarios = [];

  // Getter público para acceder a la lista
  List<User> get usuarios => _usuarios;

  // Método para agregar un usuario
  void agregarUsuario(User usuario) {
    _usuarios.add(usuario);
    notifyListeners(); // Notifica a los widgets que escuchan
  }

  // Método para editar un usuario
  void editarUsuario(int index, User usuario) {
    _usuarios[index] = usuario;
    notifyListeners();
  }

  // Método para eliminar un usuario
  void eliminarUsuario(int index) {
    _usuarios.removeAt(index);
    notifyListeners();
  }
}
