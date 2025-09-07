import 'package:flutter/material.dart';
import 'package:spotify_clone/core/theme/app_pallette.dart';
import 'package:spotify_clone/features/auth/view/pages/login_page.dart';
import 'package:spotify_clone/features/auth/view/widgets/auth_gradient_button.dart';
import 'package:spotify_clone/features/auth/view/widgets/custom_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  final nameController = TextEditingController();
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
    nameController.dispose();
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
                Text('Sign Up.', style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.center,
                ),
                SizedBox(height: 50,),
                CustomField(
                  customHintText: 'Name', 
                  getController: nameController,
                ),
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
                  labelText: 'Sign Up',
                  getRoutes: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                  }
                ),
                Divider(thickness: 0, color: Colors.transparent,),
                RichText(
                  text: TextSpan(
                    text: "Already have an account ? ",
                    style: Theme.of(context).textTheme.titleMedium,
                    children:[
                      TextSpan(
                        text: 'Sign In',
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