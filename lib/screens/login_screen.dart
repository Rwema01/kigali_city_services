import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> loginUser() async {

    try {

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login failed. Check credentials.")),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: Column(

        children: [

          /// TOP HEADER
          Container(
            height: 250,
            width: double.infinity,
            color: const Color(0xFF0D1B3D),

            child: const Center(
              child: Text(
                "Kigali Services",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          /// EMAIL FIELD
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),

            child: TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// PASSWORD FIELD
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),

            child: TextField(
              controller: passwordController,
              obscureText: true,

              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          /// LOGIN BUTTON
          SizedBox(
            width: 200,
            height: 45,

            child: ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF4B942),
              ),

              onPressed: loginUser,

              child: const Text(
                "Login",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// SIGN UP BUTTON
          TextButton(

            onPressed: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SignUpScreen(),
                ),
              );

            },

            child: const Text(
              "Create an Account",
              style: TextStyle(
                color: Color(0xFF0D1B3D),
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}