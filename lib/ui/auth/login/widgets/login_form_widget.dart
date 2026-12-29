import 'package:curso_mvvm_youtube/routing/routes.dart';
import 'package:curso_mvvm_youtube/ui/auth/login/views_models/login_viewmodel.dart';
import 'package:curso_mvvm_youtube/ui/home/widgets/home_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LoginFormWidget extends StatefulWidget {
  final LoginViewmodel loginViewmodel;

  const new({super.key, required this.loginViewmodel});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool isvisible = false;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    widget.loginViewmodel.login.addListener(_onResult);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        spacing: 16,
        children: [
          Column(
            crossAxisAlignment: .start,
            spacing: 8,
            children: [
              Text("Usuário"),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Por favor digite o usuário";
                  }
                  return null;
                },
                controller: usernameController,
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: .start,
            spacing: 8,
            children: [
              Text("Senha"),
              TextFormField(
                obscureText: isvisible,

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Por favor digite a senha";
                  }
                  return null;
                },
                controller: passwordController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isvisible = !isvisible;
                      });
                    },
                    icon: isvisible
                        ? Icon(Icons.remove_red_eye)
                        : Icon(Icons.remove_red_eye_outlined),
                  ),
                ),
              ),
            ],
          ),
          ListenableBuilder(
            listenable: widget.loginViewmodel.login,
            builder: (context, child) {
              final running = widget.loginViewmodel.login.running;
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                ),
                onPressed: _validateForm,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: running
                      ? CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        )
                      : Text("Login", style: TextStyle(color: Colors.white)),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _validateForm() {
    if (_formKey.currentState?.validate() == true) {
      final username = usernameController.text;
      final password = passwordController.text;
      widget.loginViewmodel.login.execute((username, password));
    }
  }

  void _onResult() {
    final command = widget.loginViewmodel.login;
    if (command.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text("Usuário ou senha incorreta "),
        ),
      );
    }
    if (command.completed) {
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.green,
        content: Text("Logado com Sucesso")));
    }
  }

  @override
  void dispose() {
    widget.loginViewmodel.login.removeListener(_onResult);
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
