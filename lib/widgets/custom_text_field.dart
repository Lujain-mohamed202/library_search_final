import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController Controller;
  final IconData icon;
  final String label;
  final bool obscure;

  const new({
    super.key,
    required this.Controller,
    required this.icon,
    required this.label,
    required this.obscure,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: TextFormField(
        controller: Controller,
        obscureText: obscure,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "required";
          } else if (label == "Email" && !value.contains("@123")) {
            return "must contain @123";
          } else if (label == "Password" && value.length < 8) {
            return "must be 8";
          }
          return null;
        },
        decoration: InputDecoration(prefixIcon: Icon(icon), label: Text(label)),
      ),
    );
  }
}
