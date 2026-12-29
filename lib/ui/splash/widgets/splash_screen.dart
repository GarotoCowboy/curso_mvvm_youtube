import 'package:curso_mvvm_youtube/data/repositories/auth/auth_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  final AuthRepository authRepository;
  const new({super.key, required this.authRepository});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    widget.authRepository.verifyLogin();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
