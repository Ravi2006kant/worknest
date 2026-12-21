
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../component/auth_textfield.dart';
import '../../component/btn.dart';
import '../../services/auth_service.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool isloading = false;

  final nameController = TextEditingController();
  final emailcontroller = TextEditingController();
  final passcontroller = TextEditingController();
  final passtwocontroller = TextEditingController();

  void showError(String msg) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  void nextScreen() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }

  @override
  void dispose() {
    emailcontroller.dispose();
    passcontroller.dispose();
    passtwocontroller.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // First blue circle
          Positioned(
            top: -50,
            right: -30,
            child: Container(
              height: 130,
              width: 150,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: .4),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Second blue circle
          Positioned(
            top: -70,
            right: -40,
            child: Container(
              height: 180,
              width: 180,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Register content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 20,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 130),

                  const Text(
                    "Register",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text("Please Sign in to Continue"),

                  const SizedBox(height: 20),

                  // Full Name
                  AuthTextfield(
                    cont: nameController,
                    hint: "Full Name",
                    ico: 0,
                    ob: false,
                    validators: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Name is required';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Email
                  AuthTextfield(
                    validators: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Email is required';
                      }
                      return null;
                    },
                    cont: emailcontroller,
                    hint: "Email",
                    ico: 1,
                    ob: false,
                  ),

                  const SizedBox(height: 10),

                  // Password
                  AuthTextfield(
                    validators: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                    cont: passcontroller,
                    hint: "Password",
                    ico: 2,
                    ob: true,
                  ),

                  const SizedBox(height: 10),

                  // Confirm Password
                  AuthTextfield(
                    validators: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Confirm your password';
                      }
                      if (value != passcontroller.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                    cont: passtwocontroller,
                    hint: "Confirm Password",
                    ico: 2,
                    ob: true,
                  ),

                  const SizedBox(height: 15),

                  // Register Button
                  Btn(
                    txt: "Register",
                    onPress: isloading
                        ? null
                        : () async {
                      if (nameController.text.trim().isEmpty) {
                        showError('Name is required');
                        return;
                      }

                      if (emailcontroller.text.trim().isEmpty) {
                        showError('Email is required');
                        return;
                      }

                      if (passcontroller.text.length < 6) {
                        showError(
                          'Password must be at least 6 characters',
                        );
                        return;
                      }

                      if (passcontroller.text !=
                          passtwocontroller.text) {
                        showError('Passwords do not match');
                        return;
                      }

                      setState(() {
                        isloading = true;
                      });

                      try {
                        await AuthService().register(
                          emailcontroller.text.trim(),
                          passcontroller.text.trim(),
                        );

                        nextScreen();
                      } on FirebaseAuthException catch (e) {
                        switch (e.code) {
                          case 'email-already-in-use':
                            showError(
                              'This email is already registered.',
                            );
                            break;

                          case 'invalid-email':
                            showError(
                              'Please enter a valid email address.',
                            );
                            break;

                          case 'weak-password':
                            showError(
                              'Password is too weak. Use a stronger password.',
                            );
                            break;

                          case 'operation-not-allowed':
                            showError(
                              'Email and password registration is unavailable.',
                            );
                            break;

                          case 'network-request-failed':
                            showError(
                              'Network error. Check your internet connection.',
                            );
                            break;

                          case 'too-many-requests':
                            showError(
                              'Too many attempts. Please try again later.',
                            );
                            break;

                          default:
                            showError(
                              'Something went wrong. Please try again.',
                            );
                        }
                      } catch (e) {
                        showError(
                          'Something went wrong. Please try again.',
                        );
                      } finally {
                        if (mounted) {
                          setState(() {
                            isloading = false;
                          });
                        }
                      }
                    },
                  ),

                  const SizedBox(height: 15),

                  // Login navigation
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                    child: Text.rich(
                      TextSpan(
                        text: 'Already have an Account? ',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                        children: const [
                          TextSpan(
                            text: 'Login',
                            style: TextStyle(
                              color: Colors.blue,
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
        ],
      ),
    );
  }
}
