import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.user;

    return Scaffold(
      appBar: AppBar(title: const Text("Hồ sơ cá nhân"), centerTitle: true),
      body: user == null
          ? const Center(child: Text("Chưa đăng nhập"))
          : Column(
              children: [
                const SizedBox(height: 30),
                CircleAvatar(radius: 50, backgroundImage: NetworkImage(user.avatarUrl)),
                const SizedBox(height: 15),
                Text(user.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text(user.email, style: const TextStyle(color: Colors.grey)),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: const Size(double.infinity, 50)),
                    onPressed: () {
                      userProvider.logout();
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                    child: const Text("ĐĂNG XUẤT", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
    );
  }
}