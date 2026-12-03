import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EquipePage extends StatefulWidget {
  const EquipePage({super.key});

  @override
  State<EquipePage> createState() => _EquipePageState();
}

class _EquipePageState extends State<EquipePage> {
  List membros = [];

  bool carregando = true;
  String? erro;

  @override
  void initState() {
    super.initState();
    carregarJson();
  }

  Future<void> carregarJson() async {
    try {
      String dados =
          await rootBundle.loadString('assets/equipe.json');

      if (!mounted) return;

      setState(() {
        membros = json.decode(dados);
        carregando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        erro = "Não foi possível carregar a equipe.";
        carregando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),

      appBar: AppBar(
        title: const Text("Nossa equipe"),
        centerTitle: true,
        backgroundColor: const Color(0xFF7B2FBE),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              "img/Equipe.png",
              width: double.infinity,
              height: 260,
              fit: BoxFit.cover,
            ),

            Transform.translate(
              offset: const Offset(0, -25),

              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 35),

                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Nossa equipe",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7B2FBE),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Conheça os integrantes da Athenovie e os responsáveis pelo desenvolvimento de Bico de Tucano: O Legado de Tito.",
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF343434),
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 30),

                    if (carregando)
                      const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF7B2FBE),
                        ),
                      ),

                    if (erro != null)
                      Text(
                        erro!,
                        style: const TextStyle(
                          color: Color(0xFF343434),
                        ),
                      ),

                    ...membros.asMap().entries.map((entrada) {
                      final index = entrada.key;
                      final membro = entrada.value;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),

                                child: Image.asset(
                                  membro["imagem"],
                                  width: 105,
                                  height: 105,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              const SizedBox(width: 15),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      membro["funcao"],
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF7B2FBE),
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text(
                                      membro["nome"],
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF343434),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),

                          Text(
                            membro["descricao"] ?? "",
                            style: const TextStyle(
                              fontSize: 15,
                              color: Color(0xFF343434),
                              height: 1.6,
                            ),
                          ),

                          if (index < membros.length - 1)
                            const SizedBox(height: 40),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}