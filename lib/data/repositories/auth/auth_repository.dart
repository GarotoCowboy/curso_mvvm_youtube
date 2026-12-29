import 'package:curso_mvvm_youtube/utils/result.dart';
import 'package:flutter/widgets.dart';

abstract class AuthRepository extends ChangeNotifier {

  Future<bool> get isAuthenticated;

  Future<void> verifyLogin();

  Future<Result<void>> login({
    required String username,
    required String password,
  });
  
}
