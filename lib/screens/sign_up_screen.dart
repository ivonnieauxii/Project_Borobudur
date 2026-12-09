import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}


class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _usernameController =
      TextEditingController();
  final TextEditingController _passwordController =
      TextEditingController();
  final TextEditingController _namaController = TextEditingController();

  String _errorText = '';
  bool _isSignedUp = false;
  bool _obscurePassword = true;

  void SignUp() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final name = _namaController.text.trim();
    final String username = _usernameController.text.trim();
    final String password = _passwordController.text.trim();

    if(password.length<8 || !password.contains(RegExp(r'[A-Z]'))
        || !password.contains(RegExp(r'[a-z]'))
        || !password.contains(RegExp(r'[0-9]'))
        || !password.contains(RegExp(r'[@#$%^&*(),.?":{}|<>]'))
        ){
          setState ((){
            _errorText = "Minimal 8 karakter, huruf kapital, huruf kecil, angka, dan karakter khusus";
          });
        return ;
    }
    // print("Sign Up berhasil");
    // print("Name : $name");
    // print("Username : $username");
    // print("Password : $password");

    prefs.setString('FullName', name);
    prefs.setString('Username', username);
    prefs.setString('Password', password);

    Navigator.pushReplacementNamed(context, 'signIn');
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _namaController.dispose();
    _passwordController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
      appBar: AppBar(title: Text('Sign Up')),
        body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              child: Column(
                // TODO: 4. Atur alignment
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //NAMA
                  TextFormField(
                  controller: _namaController,
                  decoration: const InputDecoration(
                  labelText: 'Nama',
                  border: OutlineInputBorder(),
                ),
              ),
                const SizedBox(height: 20,),
                // TODO 5. TextFormField nama pengguna
                  TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                  labelText: 'Nama Pengguna',
                  border: OutlineInputBorder(),
                ),
              ),
                const SizedBox(height: 20,),
                // TODO 6. TextFormField kata sandi
                const SizedBox(height: 20),
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                  labelText: 'Kata Sandi',
                  errorText: _errorText.isNotEmpty ? _errorText : null,
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscurePassword= !_obscurePassword;
                    });
                  }, // diisi setelah jadi Stateful
                  icon: Icon(_obscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility),
              ),
            
                ),
              obscureText: _obscurePassword,
            ),
            
                // TODO 7. ElevatedButton Sign In
                const SizedBox(height: 20),
                ElevatedButton(
                onPressed: () {
                  //final name = _usernameController;
                  //if(name.isEmpty) return;
                  SignUp();
                },
                child: const Text('Sign Up'),
            ),
                // TODO: 8. Pasang TextButton Sign Up
                const SizedBox(height: 10),
                RichText(
                text: TextSpan(
                text: 'Sudah punya akun?  ',
                style: const TextStyle(fontSize: 16, color: Colors.deepPurple),
                children: [
                  TextSpan(
                    text: 'Login di sini.',
                    style: const TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline),
                recognizer: TapGestureRecognizer()..onTap = () {},
              ),
            ],
              ),
            ),
            
                ],
              ),
            ),
          ),
        ),
      ),
      );
      }
    }
      