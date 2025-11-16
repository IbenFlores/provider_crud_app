import 'package:flutter/material.dart';
import '../models/user.dart';
import '../constants/app_strings.dart'; // Importamos las cadenas

class UserFormScreen extends StatefulWidget {
  final User? usuario;
  final int? indice;

  const UserFormScreen({super.key, this.usuario, this.indice});

  @override
  State<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _nombre;
  String _genero = AppStrings.genderMale; // Valor por defecto
  bool _activo = true;

  @override
  void initState() {
    super.initState();
    if (widget.usuario != null) {
      _nombre = widget.usuario!.nombre;
      _genero = widget.usuario!.genero;
      _activo = widget.usuario!.activo;
    } else {
      _nombre = '';
    }
  }

  void _setGenero(String? value) {
    if (value != null) {
      setState(() {
        _genero = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.usuario == null
              ? AppStrings.addUserTitle
              : AppStrings.editUserTitle,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _nombre,
                decoration: const InputDecoration(
                  labelText: AppStrings.nameLabel,
                ),
                validator: (value) => value == null || value.isEmpty
                    ? AppStrings.nameValidationError
                    : null,
                onSaved: (value) => _nombre = value!,
              ),
              const SizedBox(height: 20),
              const Text(AppStrings.gender),

              Row(
                children: [
                  Expanded(
                    child: ListTile(
                      title: const Text(AppStrings.genderMale),
                      leading: Radio<String>(
                        value: AppStrings.genderMale,
                        groupValue: _genero,
                        onChanged: _setGenero,
                      ),
                      onTap: () => _setGenero(AppStrings.genderMale),
                    ),
                  ),
                  Expanded(
                    child: ListTile(
                      title: const Text(AppStrings.genderFemale),
                      leading: Radio<String>(
                        value: AppStrings.genderFemale,
                        groupValue: _genero,
                        onChanged: _setGenero,
                      ),
                      onTap: () => _setGenero(AppStrings.genderFemale),
                    ),
                  ),
                ],
              ),

              SwitchListTile(
                title: const Text(AppStrings.status),
                value: _activo,
                onChanged: (value) => setState(() => _activo = value),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final user = User(
                      nombre: _nombre,
                      genero: _genero,
                      activo: _activo,
                    );
                    Navigator.pop(context, user);
                  }
                },
                child: Text(
                  widget.usuario == null
                      ? AppStrings.saveButton
                      : AppStrings.updateButton,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
