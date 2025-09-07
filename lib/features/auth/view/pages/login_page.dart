import 'package:flutter/material.dart';
import 'package:spotify_clone/core/theme/app_pallette.dart';
import 'package:spotify_clone/features/auth/view/pages/signup_page.dart';
import 'package:spotify_clone/features/auth/view/widgets/auth_gradient_button.dart';
import 'package:spotify_clone/features/auth/view/widgets/custom_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool isobscured = true;

  _setObscured(){
    setState(() {
      isobscured = !isobscured;
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Sign In.', style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.center,
                ),
                SizedBox(height: 5_0,),
                Divider(thickness: 0, color: Colors.transparent,),
                CustomField(
                  customHintText: 'Email', 
                  getController: emailController,
                ),
                Divider(thickness: 0, color: Colors.transparent,),
                Stack(
                  children: [
                    CustomField(
                      customHintText: 'Password', 
                      getController: passwordController,
                      isObscureText: isobscured,
                    ),
                    Positioned(
                      right: 0,
                      top: 15,
                      child: IconButton(
                      onPressed: (){
                        _setObscured();
                      }, 
                      icon: Icon(Icons.remove_red_eye),
                    )
                    )
                  ],
                ),
                Divider(thickness: 0, color: Colors.transparent,),
                AuthGradientButton(
                  labelText: 'Sign In',
                  getRoutes: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => const SignupPage(),
                        ),
                      );
                  }
                ),
                Divider(thickness: 0, color: Colors.transparent,),
                RichText(
                  text: TextSpan(
                    text: "Don't have an account ? ",
                    style: Theme.of(context).textTheme.titleMedium,
                    children:[
                      TextSpan(
                        text: 'Sign Up',
                        style: TextStyle(
                          color : Pallete.gradient2,
                          fontWeight: FontWeight.bold
                        )
                      )
                    ]
                  )
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}