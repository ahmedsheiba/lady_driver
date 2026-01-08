import 'package:flutter/material.dart';
import 'package:lady_driver/features/auth/presentation/viewmodels.dart/login_viewmodels.dart';

class AuthTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final String? errorText;
  final TextInputType? keyboardType;
  final bool isPassword;
  final LoginViewModel? viewModel;

  const AuthTextField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.hintText,
    this.errorText,
    this.keyboardType,
    this.isPassword = false,
    this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.right,
        keyboardType: keyboardType,
        style: TextStyle(color: Colors.purple),
        obscureText: isPassword
            ? viewModel != null
                ? !viewModel!.isPasswordVisible
                : true
            : false,
        decoration: InputDecoration(
          hintText: hintText,
          errorText: errorText,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.black),
          ),

          prefixIcon: Icon(
            isPassword ? Icons.lock_outline : Icons.email_outlined,
          ),

          suffixIcon: isPassword && viewModel != null
              ? StreamBuilder<bool>(
                  stream: viewModel!.passwordVisibleStream,
                  builder: (context, snapshot) {
                    return IconButton(
                      icon: Icon(
                        snapshot.data == true
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: viewModel!.togglePasswordVisibility,
                    );
                  },
                )
              : null,
        ),
      ),
    );
  }
}
