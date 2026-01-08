import 'dart:async';
import 'package:lady_driver/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:lady_driver/features/auth/domain/repositories/auth_repositories.dart';


class LoginViewModel {
  final AuthRepository _authRepository;
  
  final _emailController = StreamController<String>.broadcast();
  final _passwordController = StreamController<String>.broadcast();
  final _rememberMeController = StreamController<bool>.broadcast();
  final _passwordVisibleController = StreamController<bool>.broadcast();
  final _showEmailPasswordErrorController = StreamController<bool>.broadcast();

  String _email = '';
  String _password = '';
  bool _rememberMe = false;
  bool _isPasswordVisible = false;
  bool _showEmailPasswordError = false;

  LoginViewModel({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepositoryImpl() {
    _passwordVisibleController.add(_isPasswordVisible);
    _showEmailPasswordErrorController.add(_showEmailPasswordError);
  }

  Stream<String> get emailErrorStream => _emailController.stream;
  Stream<String> get passwordErrorStream => _passwordController.stream;
  Stream<bool> get rememberMeStream => _rememberMeController.stream;
  Stream<bool> get passwordVisibleStream => _passwordVisibleController.stream;
  Stream<bool> get showEmailPasswordErrorStream =>
      _showEmailPasswordErrorController.stream;

  bool get isPasswordVisible => _isPasswordVisible;

  void setEmail(String email) {
    _email = email;
    _validateEmail();
  }

  void setPassword(String password) {
    _password = password;
    _validatePassword();
  }

  void setRememberMe(bool value) {
    _rememberMe = value;
    _rememberMeController.add(_rememberMe);
  }

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    _passwordVisibleController.add(_isPasswordVisible);
  }

  void login() {
    final emailValid = _validateEmail();
    final passwordValid = _validatePassword();

    if (!emailValid || !passwordValid) {
      return;
    }

    _showEmailPasswordError = true;
    _showEmailPasswordErrorController.add(_showEmailPasswordError);
    
    _authRepository.login(_email, _password);
  }

  void forgotPassword() {
    _authRepository.forgotPassword(_email);
  }

  void navigateToSignUp() {
    _authRepository.navigateToSignUp();
  }

  bool _validateEmail() {
    if (_email.isEmpty) {
      _emailController.add('برجاء ادخال بريد الكتروني حقيقي');
      return false;
    }
    if (!_email.contains('@') || !_email.contains('.')) {
      _emailController.add('البريد الإلكتروني غير صحيح');
      return false;
    }
    _emailController.add('');
    return true;
  }

  bool _validatePassword() {
    if (_password.isEmpty) {
      _passwordController.add('برجاء ادخال كلمة مرور تحتوي على حروف وارقام');
      return false;
    }
    if (_password.length < 6) {
      _passwordController.add('كلمة المرور يجب ان تكون 6 احرف على الاقل');
      return false;
    }
    _passwordController.add('');
    return true;
  }

  void dispose() {
    _emailController.close();
    _passwordController.close();
    _rememberMeController.close();
    _passwordVisibleController.close();
    _showEmailPasswordErrorController.close();
  }
}