import 'package:curso_mvvm_youtube/ui/auth/login/views_models/login_viewmodel.dart';
import 'package:curso_mvvm_youtube/ui/auth/login/widgets/login_form_widget.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {

  final LoginViewmodel loginViewmodel;

  const new({super.key, required this.loginViewmodel});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 16,
            mainAxisAlignment: .center,
            children: [
              _LogoContainer(),
              LoginFormWidget(loginViewmodel: widget.loginViewmodel,)
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoContainer extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(16),
      decoration: BoxDecoration(
        color: Colors.deepPurple,
        borderRadius: .circular(16),
      ),
      child: Text("DummyApp Api", style: 
      TextStyle(color: Colors.white, fontSize: 24,fontWeight: .bold)),
    );
  }
}
