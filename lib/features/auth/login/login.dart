import 'package:ecommerce2/features/Home/home_page.dart';
import 'package:ecommerce2/features/auth/Register/register.dart';
import 'package:ecommerce2/features/auth/login/provider/auth_provider.dart';
import 'package:ecommerce2/features/auth/login/widgets/custom_button.dart';
import 'package:ecommerce2/features/auth/login/widgets/custom_text.dart';
import 'package:ecommerce2/features/auth/login/widgets/custom_text_field.dart';
import 'package:ecommerce2/utilis/custom_gradient_color.dart';
import 'package:ecommerce2/utilis/navigate_with_animate.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

 

  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LoginProvider>(context);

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
                      Icons.shopping_bag,
                      size: 80,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    const SizedBox(height: 20),

                    const CustomText(
                      text: 'Welcome Back!',
                      color: Colors.white,
                      fontSize: 28,
                    ),
                    const SizedBox(height: 8),
                    CustomText(text: "Login to continue your shopping",
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 14,
                    ),
                   
                    const SizedBox(height: 40),

                    CustomTextField(
                      labelText: 'Email',
                      icon: Icons.email,
                      controller: emailController,
                    ),
                    const SizedBox(height: 16),

                    CustomTextField(
                      labelText: 'Password',
                      icon: Icons.lock,
                      controller: passwordController,
                    ),
                    const SizedBox(height: 24),

                    loginProvider.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : CustomButton(
                            onPressed: () async {
                              if (formKey.currentState!.validate()) {
                                await loginProvider.login(
                                  emailController.text.trim(),
                                  passwordController.text.trim(),
                                );

                                if (loginProvider.token != null) {
                                  // ✅ بانيميشن للهوم
                                  NavigateWithAnimate.navigateWithAnimation(context, const HomePage());
                                } else if (loginProvider.error != null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(loginProvider.error!),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              }
                            },
                            text: 'Login',
                            backgraoundColor: Colors.white,
                            textColor: Colors.black,
                          ),
                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14),
                        ),
                        TextButton(
                          onPressed: () {
                           NavigateWithAnimate. navigateWithAnimation(context, const Register());
                          },
                          child: const Text(
                            "Sign Up",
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
