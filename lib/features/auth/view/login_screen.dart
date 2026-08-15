import 'dart:developer';
import 'package:claimit_app/core/extensions/screenextension.dart';
import 'package:claimit_app/core/routes/route_names.dart';
import 'package:claimit_app/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:flutter/gestures.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:glass_kit/glass_kit.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    log('Login Screen Rebuilt');
    final controller = context.read<AuthViewModel>();
    final controllerwatch = context.watch<AuthViewModel>();
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.screenwidth * 0.05,
                vertical: context.screenheight * 0.02,
              ),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Center(
                      child: Column(
                        children: [
                          RepaintBoundary(
                            child: GlassContainer.clearGlass(
                              padding: EdgeInsets.all(10),
                              width: context.screenwidth * 0.4,
                              height: context.screenheight * 0.2,

                              borderRadius: BorderRadius.circular(100),
                              blur: 5,
                              color: Colors.white.withValues(alpha: 0.1),
                              borderWidth: 0.5,
                              // borderColor: Colors.amber,
                              elevation: 10,
                              child: RepaintBoundary(
                                child: Image.asset(
                                  'Assets/icon.png',
                                  cacheHeight: context.cacheDimH(0.2),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: context.screenheight * 0.02),
                          const Text(
                            'Welcome back 😎',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.5,
                            ),
                          ),
                          SizedBox(height: context.screenheight * 0.01),
                          Text(
                            'Log in to Continue',
                            style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: context.screenheight * 0.05),

                    _buildLabel('Email'),
                    SizedBox(height: context.screenheight * 0.02),
                    TextFormField(
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(color: Colors.white, fontSize: 15),
                      decoration: _inputDecoration(
                        hint: 'you@gmail.com',
                        prefixIcon: Icons.mail_outline,
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Enter your email';
                        }
                        if (!val.contains('@')) return 'Enter a valid email';
                        return null;
                      },
                    ),

                    SizedBox(height: context.screenheight * 0.035),

                    _buildLabel('Password'),
                    SizedBox(height: context.screenheight * 0.02),
                    TextFormField(
                      controller: controller.passwordController,
                      obscureText: controller.obscurePassword,
                      style: const TextStyle(color: Colors.white, fontSize: 15),
                      decoration: _inputDecoration(
                        hint: '••••••••',
                        prefixIcon: Icons.lock_outline,
                        suffixIcon: GestureDetector(
                          onTap:
                              () => setState(
                                () =>
                                    controller.obscurePassword =
                                        !controller.obscurePassword,
                              ),
                          child: Icon(
                            controllerwatch.obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.grey[600],
                            size: 20,
                          ),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Enter your password';
                        }
                        if (val.length < 6) return 'Minimum 6 characters';
                        return null;
                      },
                    ),

                    SizedBox(height: context.screenheight * 0.02),

                    InkWell(
                      onTap: () {
                        controllerwatch.isLoading
                            ? null
                            : controller.login(
                              controller.emailController.text.trim(),
                              controller.passwordController.text.trim(),
                            );
                      },
                      child: RepaintBoundary(
                        child: GlassContainer.clearGlass(
                          height: context.screenheight * 0.065,
                          width: context.screenwidth,
                          borderRadius: BorderRadius.circular(10),
                          blur: 5,
                          color: Colors.white.withValues(alpha: 0.1),
                          borderWidth: 0.5,
                          elevation: 10,
                          child: Center(
                            child:
                                controllerwatch.isLoading
                                    ? SizedBox(
                                      width: context.screenwidth * 0.06,
                                      height: context.screenheight * 0.03,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 3,
                                        color: Colors.white,
                                      ),
                                    )
                                    : Text(
                                      'Log In',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: context.screenheight * 0.02),

                    Center(
                      child: RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                          children: [
                            const TextSpan(text: "Don't Have An Account? "),
                            TextSpan(
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      Get.toNamed(RouteNames.registerpage);
                                    },
                              text: "Register Here",
                              style: const TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.grey[500],
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.8,
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[700], fontSize: 14),
      prefixIcon: Icon(prefixIcon, color: Colors.grey[600], size: 20),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: const Color(0xFF1E1E1E),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[800]!, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[800]!, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF1A73E8), width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 0.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}
