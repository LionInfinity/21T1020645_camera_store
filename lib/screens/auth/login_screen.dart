import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/user_provider.dart';
import '../../../models/user.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.camera_alt, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            const Text("LION CAMERA", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            const TextField(decoration: InputDecoration(labelText: "Email", border: OutlineInputBorder())),
            const SizedBox(height: 15),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: "Mật khẩu", border: OutlineInputBorder())),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  final mockUser = User(
                    name: "LionInfinity",
                    email: "lion@example.com",
                    avatarUrl: "https://ui-avatars.com/api/?name=Lion+Infinity",
                  );
                  Provider.of<UserProvider>(context, listen: false).setUser(mockUser);
                  Navigator.pushReplacementNamed(context, '/home');
                },
                child: const Text("ĐĂNG NHẬP"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}