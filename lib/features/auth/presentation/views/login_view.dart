import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lady_driver/features/auth/presentation/viewmodels.dart/login_viewmodels.dart';
import '../widgets/auth_text_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginViewModel _viewModel = LoginViewModel();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() {
      _viewModel.setEmail(_emailController.text);
    });
    _passwordController.addListener(() {
      _viewModel.setPassword(_passwordController.text);
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 24.sp),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'تسجيل دخول',
          style: TextStyle(
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: SizedBox(
        height: MediaQuery.of(context).size.height - AppBar().preferredSize.height - MediaQuery.of(context).padding.top,
        child: Column( 
          mainAxisAlignment: MainAxisAlignment.spaceBetween, 
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 38.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Image.asset(
                          "assets/logo2.png",
                          width: 2700.w,
                          height: 150.h,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      StreamBuilder<String>(
                        stream: _viewModel.emailErrorStream,
                        builder: (context, snapshot) {
                          return AuthTextField(
                            controller: _emailController,
                            labelText: 'البريد الالكتروني',
                            hintText: 'ادخل البريد الالكتروني',
                            errorText: snapshot.data,
                            keyboardType: TextInputType.emailAddress,
                          );
                        },
                      ),
                      SizedBox(height: 16.h),
                      StreamBuilder<String>(
                        stream: _viewModel.passwordErrorStream,
                        builder: (context, snapshot) {
                          return AuthTextField(
                            controller: _passwordController,
                            labelText: 'كلمة المرور',
                            hintText: 'ادخل كلمة المرور',
                            errorText: snapshot.data,
                            isPassword: true,
                            viewModel: _viewModel,
                          );
                        },
                      ),
                      SizedBox(height: 8.h),
                      StreamBuilder<bool>(
                        stream: _viewModel.showEmailPasswordErrorStream,
                        builder: (context, snapshot) {
                          if (snapshot.data == true) {
                            return Text(
                              'البريد الإلكتروني او كلمه المرور غير صحيحة',
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 14.sp,
                              ),
                            );
                          }
                          return SizedBox();
                        },
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {
                              _viewModel.forgotPassword();
                            },
                            child: Text(
                              'هل نسيت كلمة المرور؟',
                              style: TextStyle(fontSize: 14.sp),
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'تذكرني',
                                style: TextStyle(fontSize: 14.sp),
                              ),
                              StreamBuilder<bool>(
                                stream: _viewModel.rememberMeStream,
                                builder: (context, snapshot) {
                                  return Checkbox(
                                    value: snapshot.data ?? false,
                                    onChanged: (value) {
                                      _viewModel.setRememberMe(value ?? false);
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),

                      SizedBox(height: 24.h),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(Colors.purple),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          onPressed: () {
                            _viewModel.login();
                          },
                          child: Padding(
                            padding: EdgeInsets.all(16.w),
                            child: Text(
                              'تسجيل دخول',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18.sp),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: TextButton(
                onPressed: () {
                  _viewModel.navigateToSignUp();
                },
                child: Text(
                  'ليس لديك حساب ؟ إنشاء حساب',
                  style: TextStyle(fontSize: 16.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}