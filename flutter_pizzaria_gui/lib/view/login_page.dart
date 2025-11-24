import 'package:flutter/material.dart';
import 'register_page.dart';
import 'home_page.dart';
import '../helpers/user_helper.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  final UserHelper helper = UserHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 50.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              
              const Icon(
                Icons.local_pizza_outlined, 
                size: 80,
                color: Color(0xFF008C45), 
              ),
              
              const SizedBox(height: 10),

              const Text(
                "Pizzarias Premiadas",
                style: TextStyle(
                  fontSize: 28, 
                  fontWeight: FontWeight.bold, 
                  color: Color(0xFFCD212A), 
                  fontFamily: 'Cursive', 
                  letterSpacing: 1.0,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 50), 

        
              TextField(
                controller: _userController,
                decoration: const InputDecoration(
                  labelText: "Usuário",
                  prefixIcon: Icon(Icons.person, color: Colors.grey),
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFF008C45))),
                  contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                ),
              ),
              
              const SizedBox(height: 20),
              
              TextField(
                controller: _passController,
                decoration: const InputDecoration(
                  labelText: "Senha",
                  prefixIcon: Icon(Icons.lock, color: Colors.grey),
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFF008C45))),
                  contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                ),
                obscureText: true,
              ),

              const SizedBox(height: 30),
              
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFCD212A), 
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 2,
                  ),
                  onPressed: _doLogin,
                  child: const Text(
                    "ACESSAR", 
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
                  ),
                ),
              ),
              
              const SizedBox(height: 15),
              
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterPage()));
                },
                child: const Text(
                  "Não tem conta? Cadastre-se",
                  style: TextStyle(color: Color(0xFF008C45), fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 40),

              
              Opacity(
                opacity: 0.9, 
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/pizza_gif.gif',
                    height: 80, 
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      
                      return const SizedBox.shrink(); 
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _doLogin() async {
    if (_userController.text.isEmpty || _passController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Preencha usuário e senha!"), backgroundColor: Colors.orange),
      );
      return;
    }

    showDialog(
      context: context, 
      barrierDismissible: false, 
      builder: (c) => const Center(child: CircularProgressIndicator(color: Color(0xFFCD212A)))
    );

    try {
      final user = await helper.login(_userController.text, _passController.text);
      
      Navigator.pop(context); 

      if (user != null) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Dados incorretos."), backgroundColor: Colors.redAccent),
        );
      }
    } catch (e) {
      Navigator.pop(context); 
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erro: $e"), backgroundColor: Colors.red),
      );
    }
  }
}