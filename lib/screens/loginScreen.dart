import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../entities/username.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController mail = TextEditingController();
    TextEditingController password = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: mail,
              decoration: const InputDecoration(
                labelText: 'Usuario',
              ),
            ),
            TextField(
              controller: password,
              decoration: const InputDecoration(
                labelText: 'Contraseña',
              ),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (mail.text == myUser.mail && password.text == myUser.password) {
                  context.go('/data');
                } else {
                  if (mail.text.contains(" ")) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("El mail tiene espacios"),
                      ),
                    );
                  } else if (password.text.contains(" ")) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("La contraseña tiene espacios"),
                      ),
                    );
                  } else if (password.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("La contraseña está vacía"),
                      ),
                    );
                  } else if (mail.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("El mail está vacío"),
                      ),
                    );
                  } else if (!mail.text.contains("@")) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("El mail no contiene @"),
                      ),
                    );
                  } else if (!mail.text.contains(".com")) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("El mail no contiene .com"),
                      ),
                    );
                  } else if (password.text.length <= 4) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("La contraseña es muy corta"),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "La contraseña y/o el mail son incorrectos",
                        ),
                      ),
                    );
                  }
                }
              },
              child: const Text("Ingresar"),
            ),
          ],
        ),
      ),
    );
  }
}