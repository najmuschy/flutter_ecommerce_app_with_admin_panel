import 'package:amazon_clone/constants/global_variables.dart';
import 'package:amazon_clone/features/auth/services/auth_service.dart';
import 'package:amazon_clone/features/common/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import '../../common/widgets/custom_button.dart';

enum Auth { signIn, signUp }

class LoginScreen extends StatefulWidget {
  static const String routeName = '/login-screen';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  Auth _auth = Auth.signUp;

  final GlobalKey<FormState> _signUpKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _signInKey = GlobalKey<FormState>();

  // Sign Up Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Sign In Controllers
  final AuthService _authService = AuthService();

  void signUpUser(BuildContext context) {
    _authService.signUpUser(context: context, email: _emailController.text, password: _passwordController.text, name: _nameController.text);
  }
  void signInUser(BuildContext context) {
    print(('clicked'));
    _authService.logInUser(context: context, email: _emailController.text, password: _passwordController.text);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GlobalVariables.greyBackgroundCOlor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),

              // -------- Create Account Radio --------
              Material(
                color: _auth == Auth.signUp
                    ? GlobalVariables.backgroundColor
                    : GlobalVariables.greyBackgroundCOlor,
                child: InkWell(
                  onTap: () => setState(() => _auth = Auth.signUp),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        Radio<Auth>(
                          value: Auth.signUp,
                          groupValue: _auth,
                          onChanged: (val) {
                            setState(() => _auth = val!);
                          },
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Create Account',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // -------- Create Account Form --------
              if (_auth == Auth.signUp)
                Container(
                  padding: const EdgeInsets.all(16),
                  color: GlobalVariables.backgroundColor,
                  child: Form(
                    key: _signUpKey,
                    child: Column(
                      children: [
                        CustomTextFormField(
                            controller: _nameController, hintText: 'Name'),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                            controller: _emailController, hintText: 'Email'),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                            controller: _passwordController, hintText: 'Password'),
                        const SizedBox(height: 16),
                        CustomButton(
                          onSubmit: () {
                            if (_signUpKey.currentState!.validate()) {
                              // Sign Up logic
                              signUpUser(context);
                            }
                          },
                          label: 'Sign Up',
                        ),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 16),

              // -------- Sign In Radio --------
              Material(
                color: _auth == Auth.signIn
                    ? GlobalVariables.backgroundColor
                    : GlobalVariables.greyBackgroundCOlor,
                child: InkWell(
                  onTap: () => setState(() => _auth = Auth.signIn),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        Radio<Auth>(
                          value: Auth.signIn,
                          groupValue: _auth,
                          onChanged: (val) {
                            setState(() => _auth = val!);
                          },
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Sign In',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // -------- Sign In Form --------
              if (_auth == Auth.signIn)
                Container(
                  padding: const EdgeInsets.all(16),
                  color: GlobalVariables.backgroundColor,
                  child: Form(
                    key: _signInKey,
                    child: Column(
                      children: [
                        CustomTextFormField(
                            controller: _emailController, hintText: 'Email'),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                            controller: _passwordController, hintText: 'Password'),
                        const SizedBox(height: 16),
                        CustomButton(
                          onSubmit: () {
                            if (_signInKey.currentState!.validate()) {
                              // Sign In logic
                              signInUser(context);

                            }
                          },
                          label: 'Sign In',
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}