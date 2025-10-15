import 'package:flutter/material.dart';
import 'CustomTextField.dart';
import 'CustomButton.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Registro de Usuario',
      theme: ThemeData.dark(),
      home: RegistroPage(),
    );
  }
}

class RegistroPage extends StatefulWidget {
  @override
  _RegistroPageState createState() => _RegistroPageState();
}

class _RegistroPageState extends State<RegistroPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;

  final TextEditingController _passController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Registro de Usuario"),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 20),
        children: [
          Center(
            child: Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage("https://i.imgur.com/5y2tskt.jpeg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Divider(color: Colors.green, indent: 30, endIndent: 30),
          Form(
            key: _formKey,
            autovalidateMode: _autoValidate,
            child: Column(
              children: [
                CustomTextField(
                    hint: "Nombre",
                    miIcono: Icon(Icons.person),
                    validator: _validateNombre),
                CustomTextField(
                    hint: "Apellido Paterno",
                    miIcono: Icon(Icons.person_outline),
                    validator: _validateNombre),
                CustomTextField(
                    hint: "Apellido Materno",
                    miIcono: Icon(Icons.person_outline),
                    validator: _validateNombre),
                CustomTextField(
                    hint: "Correo Electrónico",
                    miIcono: Icon(Icons.mail),
                    validator: _validateEmail),
                CustomTextField(
                    hint: "Teléfono Celular",
                    miIcono: Icon(Icons.phone),
                    validator: _validateTelefono),
                CustomTextField(
                    hint: "Contraseña",
                    miIcono: Icon(Icons.lock),
                    validator: _validatePassword,
                    isPassword: true,
                    controller: _passController),
                CustomTextField(
                    hint: "Confirmar Contraseña",
                    miIcono: Icon(Icons.lock_outline),
                    validator: _validateConfirmPassword,
                    isPassword: true,
                    controller: _confirmPassController),
                SizedBox(height: 20),
                CustomButton(
                    texto: "Registrar",
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        _showSnackBar(context, "Registro exitoso 🎉");
                      } else {
                        setState(() {
                          _autoValidate = AutovalidateMode.always;
                        });
                      }
                    })
              ],
            ),
          ),
        ],
      ),
    );
  }

  String? _validateNombre(String? value) {
    if (value == null || value.isEmpty) return "Campo obligatorio";
    if (!RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$').hasMatch(value))
      return "Solo letras permitidas";
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Campo obligatorio";
    if (!RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(value))
      return "Correo no válido";
    return null;
  }

  String? _validateTelefono(String? value) {
    if (value == null || value.isEmpty) return "Campo obligatorio";
    if (!RegExp(r'^[0-9]{10}$').hasMatch(value))
      return "Debe contener 10 dígitos numéricos";
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Campo obligatorio";
    if (value.length < 6)
      return "La contraseña debe tener al menos 6 caracteres";
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return "Campo obligatorio";
    if (value != _passController.text) return "Las contraseñas no coinciden";
    return null;
  }


  void _showSnackBar(BuildContext context, String message) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: Colors.green,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
