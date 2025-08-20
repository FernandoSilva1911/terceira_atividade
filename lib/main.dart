import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool autenticado = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(onLogin: () {
          setState(() {
            autenticado = true;
          });
          Navigator.pushReplacementNamed(context, '/home');
        }),
        '/home': (context) => autenticado ? HomePage() : LoginPage(onLogin: () {
          setState(() {
            autenticado = true;
          });
          Navigator.pushReplacementNamed(context, '/home');
        }),
        '/detalhes': (context) {
          final dados = ModalRoute.of(context)!.settings.arguments as Map<String, String>;
          return autenticado ? DetalhesPage(dados: dados) : LoginPage(onLogin: () {
            setState(() {
              autenticado = true;
            });
            Navigator.pushReplacementNamed(context, '/home');
          });
        },
      },
    );
  }
}

class LoginPage extends StatelessWidget {
  final VoidCallback onLogin;
  LoginPage({required this.onLogin});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: onLogin,
          child: Text("Entrar"),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/detalhes',
              arguments: {
                'nome': 'Fernando Silva',
                'dataNascimento': '29/10/2004',
                'telefone': '99999-9999'
              },
            );
          },
          child: Text("Ir para detalhes"),
        ),
      ),
    );
  }
}

class DetalhesPage extends StatelessWidget {
  final Map<String, String> dados;
  DetalhesPage({required this.dados});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Nome: ${dados['nome']}"),
          Text("Data de Nascimento: ${dados['dataNascimento']}"),
          Text("Telefone: ${dados['telefone']}"),
        ],
      ),
    );
  }
}