import 'package:flutter/material.dart';
import 'package:shop_app/views/screens/login_screen.dart';
import 'package:shop_app/views/widgets/custom_Text_Form_field.dart';
import 'package:shop_app/views/widgets/custom_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Register',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 80,
                  child: Icon(
                    Icons.shopping_cart,
                    size: 80,
                    color: Colors.redAccent,
                  ),
                ),
                SizedBox(height: 20),
                CustomTextFormField(
                  text: 'email',
                  prefixIcon: Icon(Icons.email),
                  isPass: false,    
                ),
                SizedBox(height: 20),
                CustomTextFormField(
                  text: 'Password',
                  prefixIcon: Icon(Icons.lock),
                  isPass: true,
                ),
                SizedBox(height: 20),
                CustomTextFormField(
                  text: 'name',
                  prefixIcon: Icon(Icons.person),
                  isPass: false,
                ),
                SizedBox(height: 20),
                CustomTextFormField(
                  isPass: false,
                  text: 'phone',
                  prefixIcon: Icon(Icons.phone),
                ),
                SizedBox(height: 20),
                CustomButton(
                  text: 'Register',
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return LoginScreen();
                          },
                        ),
                      );
                    }
                  },
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'have an account?',
                      style: TextStyle(color: Colors.grey),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return LoginScreen();
                            },
                          ),
                        );
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
