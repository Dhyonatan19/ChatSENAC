import 'package:flutter/material.dart';
import 'package:primeiro_app/Utilitarios/TiposFontes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(child: Login()),
      ),
    );
  }
}

class Login extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FlutterLogo(size: 28),
                  SizedBox(width: 8),
                  Text(
                    "ChatSenac",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 32),

              // Boas-vindas
              Text(
                "Entre na sua conta",
                style: Tiposfontes.h1,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                "Coloque o seu email e senha para logar",
                style:Tiposfontes.subititulo,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32),

              // Campo de Email
              Text("Email", style: TextStyle(fontWeight: FontWeight.w500)),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "seu@email.com",
                ),
              ),
              SizedBox(height: 16),

              // Campo de Senha
              Text("Senha", style: TextStyle(fontWeight: FontWeight.w500)),
              SizedBox(height: 8),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "••••••••",
                ),
              ),
              SizedBox(height: 8),

              // Esqueceu a Senha alinhado à direita
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {},
                  child: Text(
                    "Esqueceu a Senha?",
                    style: Tiposfontes.link,
                  ),
                ),
              ),
              SizedBox(height: 24),

              // Botão Entrar
              ElevatedButton(
                onPressed: () {},
                child: Text("Entrar"),
              ),
              SizedBox(height: 24),


              Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text("Ou", style: TextStyle(color: Colors.grey)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              SizedBox(height: 24),

              // Botões Sociais
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.g_mobiledata, size: 30),
                label: Text("Continuar com Google"),
              ),
              SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.facebook),
                label: Text("Continuar com Facebook"),
              ),
              SizedBox(height: 32),

              // Rodapé: Não tem uma conta? Cadastre-se
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Não tem uma conta? "),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "Cadastre-se",
                      style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
