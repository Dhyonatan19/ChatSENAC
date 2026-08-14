import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:primeiro_app/paginas/cadastro.dart';
import 'package:primeiro_app/paginas/dashboard.dart';
import 'package:primeiro_app/utilitarios/tipografia.dart';
import 'package:http/http.dart' as http;


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailControlador = TextEditingController();
  final senhaControlador = TextEditingController();

  // 1. Variável criada para controlar o estado de visibilidade
  bool isObscure = true;

  Future<void> fazerLogin() async {
    const baseUrl = String.fromEnvironment("API_URL"); gitggg
    var url = Uri.http("baseUrl", "/api/login");
    var resposta = await http.post(
      url,
      headers: {
        "content-Type": "application/json",
      },
      body: jsonEncode({'email': emailControlador.text, 'senha': senhaControlador.text}),
    );

    if (resposta.statusCode != 200) {
      var dados = jsonDecode(resposta.body);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${dados["message"] ?? "Erro ao logar"}")),
        );
      }
      return;
    }
    var dados = jsonDecode(resposta.body);
    var nomeUsuario = dados["nomeUsuario"]?? "Usuario";

    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (build) => Dashboard(nomeUsuario: nomeUsuario,)),
      );
    }
  }

  // 2. Função que retorna o ícone correto baseado no valor de isObscure
  Icon obterIconeSenha() {
    return isObscure ? const Icon(Icons.visibility_off) : const Icon(Icons.visibility);
  }

  // 3. Função para trocar o valor de isObscure
  void alternarVisibilidadeSenha() {
    setState(() {
      isObscure = !isObscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(children: [const FlutterLogo(size: 18), const Text("ChatSENAC")]),
                const SizedBox(height: 32),

                // Titulos
                Text("Entre na sua Conta", style: Tipografia.h1),
                const SizedBox(height: 12),
                Text(
                  "Coloque o seu email e senha para logar",
                  style: Tipografia.subtitulo,
                ),
                const SizedBox(height: 32),

                // Campos
                Text("Email", style: Tipografia.subtitulo),
                TextField(
                  controller: emailControlador,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text("Senha", style: Tipografia.subtitulo),

                // Campo de Senha Modificado
                TextField(
                  controller: senhaControlador,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    // SuffixIcon modificado para aceitar o clique e rodar as funções solicitadas
                    suffixIcon: IconButton(
                      icon: obterIconeSenha(),
                      onPressed: alternarVisibilidadeSenha,
                    ),
                  ),
                  obscureText: isObscure, // Valor dinâmico baseado no estado
                ),
                const SizedBox(height: 16),
                InkWell(
                  onTap: () {},
                  child: Text(
                    "Esqueceu a senha?",
                    textAlign: TextAlign.right,
                    style: Tipografia.link,
                  ),
                ),
                const SizedBox(height: 24),
                // Botões
                ElevatedButton(
                  onPressed: fazerLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text("Entrar", style: Tipografia.subtitulo),
                ),
                const SizedBox(height: 24),
                const Text("Ou", textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Image.asset("assets/imagens/google-icon.png", height: 18),
                      Text("Continuar com Google", style: Tipografia.subtitulo),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Image.asset(
                        "assets/imagens/facebook-icon.png",
                        height: 18,
                      ),
                      Text(
                        "Continuar com Facebook",
                        style: Tipografia.subtitulo,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 54),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 6,
                  children: [
                    Text("Não tem uma conta?", style: Tipografia.subtitulo),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (build) => Cadastro()),
                        );
                      },
                      child: Text("Cadastre-se", style: Tipografia.link),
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




