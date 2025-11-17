import 'package:flutter/material.dart';
import 'package:h1d023087_tugas7/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  // ignore: prefer_typing_uninitialized_variables
  var namauser;

  void _saveUsername() async {
  // Inisialisasi Shared Preferences
  SharedPreferences prefs = await SharedPreferences.getInstance();
  
  // Simpan Username ke local storage
  prefs.setString('username', _usernameController.text);
  }

  _showInput(namacontroller, placeholder, isPassword) {
  return TextField(
    controller: namacontroller,
    obscureText: isPassword,
    decoration: InputDecoration(
      hintText: placeholder,
      prefixIcon: Icon(
        isPassword ? Icons.lock : Icons.person,
        color: Colors.deepPurple,
      ),
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
      ),
      ), // InputDecoration
    ); // TextField
  }

  _showDialog(pesan, alamat) {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(pesan),
        actions: [
          TextButton(
            child: const Text('OK'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => alamat,
                  ), // MaterialPageRoute
                );
              },
            ), // TextButton
          ],
        ); // AlertDialog
      },
    );
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.deepPurple,
            Colors.purple,
            Colors.pinkAccent,
          ],
        ),
      ),
      child: Center(
        child: Card(
          margin: const EdgeInsets.all(32),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.account_circle,
                  size: 80,
                  color: Colors.deepPurple,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Please sign in to continue',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 32),
                _showInput(_usernameController, 'Username', false),
                const SizedBox(height: 16),
                _showInput(_passwordController, 'Password', true),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    child: const Text('LOGIN', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    onPressed: () {
                      if (_usernameController.text == 'admin' &&
                          _passwordController.text == 'admin') {
                        // save Username
                        _saveUsername();

                        // Show alert
                        _showDialog('Berhasil Login! 🎉', const HomePage());
                      } else {
                        // Show alert
                        _showDialog('Username atau Password Salah! ❌', const LoginPage());
                      }
                    },
                  ), // ElevatedButton
                ),
              ],
            ), // Column
          ),
        ),
      ), // Container
    ), // Container
  ); // Scaffold
}

}



