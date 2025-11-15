import 'package:ecommerce2/features/auth/login/login.dart';
import 'package:ecommerce2/features/auth/login/widgets/custom_button.dart';
import 'package:ecommerce2/features/auth/login/widgets/custom_text.dart';
import 'package:ecommerce2/features/auth/login/widgets/custom_text_field.dart';
import 'package:ecommerce2/utilis/custom_gradient_color.dart';
import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void _navigateWithAnimation(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final offsetAnimation = Tween(
            begin: const Offset(-1, 0), // 👈 هنا من الشمال
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut));

          final reverseOffsetAnimation = Tween(
            begin: Offset.zero,
            end: const Offset(-1, 0),
          ).animate(CurvedAnimation(parent: secondaryAnimation, curve: Curves.easeInOut));

          return SlideTransition(
            position: offsetAnimation,
            child: SlideTransition(
              position: reverseOffsetAnimation,
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const CustomGradientColor(),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.person_add,
                      size: 80,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    const SizedBox(height: 20),

                    const CustomText(
                      text: 'Create Account',
                      color: Colors.white,
                      fontSize: 28,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Sign up to start your shopping journey",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Name field
                    CustomTextField(
                      labelText: 'Full Name',
                      icon: Icons.person,
                      controller: nameController,
                    ),
                    const SizedBox(height: 16),

                    // Email field
                    CustomTextField(
                      labelText: 'Email',
                      icon: Icons.email,
                      controller: emailController,
                    ),
                    const SizedBox(height: 16),

                    // Password field
                    CustomTextField(
                      labelText: 'Password',
                      icon: Icons.lock,
                      controller: passwordController,
                    ),
                    const SizedBox(height: 24),

                    CustomButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          // Handle registration logic here
                          print('Registering user: ${nameController.text}, Email: ${emailController.text}');
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Registration Successful!")),
                          
                          );
                            Navigator.pushNamed(context, 'home');
                        }
                      },
                      text: 'Sign Up',
                      backgraoundColor: Colors.white,
                      textColor: Colors.black,
                    ),
                    const SizedBox(height: 16),

                    // Already have an account? Login
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account?",
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14),
                        ),
                        TextButton(
                          onPressed: () {
                            _navigateWithAnimation(context, const Login());
                          },
                          child: const Text(
                            "Login",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
