import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:library_search_final/providers/auth_provider.dart';
import 'package:library_search_final/screens/login.dart';
import 'package:library_search_final/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  new({super.key});

  final formkey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final phone = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Scaffold(
      body: Form(
        key: formkey,
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            spacing: 20,
            children: [
              Icon(Icons.account_circle, size: 100),
              CustomTextField(
                Controller: name,
                icon: Icons.person,
                label: "Name",
                obscure: false,
              ),
              CustomTextField(
                Controller: email,
                icon: Icons.email,
                label: "Email",
                obscure: false,
              ),
              CustomTextField(
                Controller: password,
                icon: Icons.lock,
                label: "Password",
                obscure: true,
              ),
              CustomTextField(
                Controller: phone,
                icon: Icons.phone,
                label: "Phone",
                obscure: false,
              ),

              ElevatedButton(
                onPressed: () async {
                  if (!formkey.currentState!.validate())
                    return;
                  else {
                    final success = await provider.signup(
                      name: name.text,
                      phone: phone.text,
                      password: password.text,
                      email: email.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${provider.auth?.message}")),
                    );
                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    }
                  }
                },
                child: Text("Sign Up", style: TextStyle(color: Colors.black)),
              ),
              MaterialButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                },
                child: Text(
                  "Already have an account ? login",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
