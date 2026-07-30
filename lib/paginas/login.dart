import 'package:flutter/material.dart';
import 'package:primeiro_app/Utilitarios/tipos_fontes.dart';
import 'package:primeiro_app/paginas/login.dart' show Login;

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
                style: Tiposfontes.subititulo,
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
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                    suffixIcon: Icon(Icons.visibility_off)
                  ),

                ),

              SizedBox(height: 8),

              // Esqueceu a Senha alinhado à direita
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {},
                  child: Text("Esqueceu a Senha?", style: Tiposfontes.link),
                ),
              ),
              SizedBox(height: 24),

              // Botão Entrar
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  //botao quadrado
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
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
                icon: Image.asset("assets/imagens/google-icon.png", width: 20),
                label: Text("Continuar com Google"),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  //botao quadrado
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Image.asset(
                  "assets/imagens/facebook-icon.png",
                  height: 20,
                ),
                label: const Text("Continuar com Facebook"),

                //cor do botao
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  //botao quadrado
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
              ),
              SizedBox(height: 100),

              // Rodapé: Não tem uma conta? Cadastre-se
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Não tem uma conta? "),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "Cadastre-se",
                      style: TextStyle(
                        color: Colors.blue,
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
    );
  }
}
