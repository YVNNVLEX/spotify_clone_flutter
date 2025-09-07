import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  const CustomField({
    super.key, 
    required this.customHintText,
    required this.getController,
    this.isObscureText = false,
  });

  final String customHintText;
  final TextEditingController getController;
  final bool isObscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: getController,
      decoration: InputDecoration(
        labelText: customHintText,
        floatingLabelBehavior: FloatingLabelBehavior.never,
      ),
      obscureText: isObscureText, // masquer du text, on passe de trrt => ****
      validator: (value){
        if(value!.trim().isEmpty){
          return '$customHintText is empty please fill it !';
        }
        return null;
      },
    );
  }
}