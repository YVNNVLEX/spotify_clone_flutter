import 'package:flutter/material.dart';
import 'package:spotify_clone/core/theme/app_pallette.dart';

class AuthGradientButton extends StatelessWidget {
  const AuthGradientButton({super.key, required this.labelText, required this.getRoutes});

  final String labelText;
  final VoidCallback getRoutes;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment(0.8, 1),
          colors: <Color>[
            Pallete.gradient1,
            Pallete.gradient2
          ]
        ),
      ),
      child: ElevatedButton(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          backgroundColor:WidgetStatePropertyAll(Colors.transparent),
          shadowColor: WidgetStatePropertyAll(Colors.transparent),
        ),
        onPressed: getRoutes,
        child: Text(labelText, style: TextStyle(fontSize: 20, color: Colors.white),),
      ),
    );
  }
}