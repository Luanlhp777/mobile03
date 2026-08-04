import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 203, 203, 201),
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text(
            'Adicionando novos widgets',
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Olá, Pessoal!',
                style: TextStyle(fontSize: 40, color: const Color.fromARGB(255, 21, 48, 183)),
              ),

              SizedBox(height: 10),

              Text(
                'Estudando Flutter',
                style: TextStyle(fontSize: 35, color: const Color.fromARGB(255, 7, 161, 38)),
              ),

              SizedBox(height: 15),

              Text(
                'Bora Codar',
                style: TextStyle(fontSize: 30, color: const Color.fromARGB(255, 216, 138, 19)),
              ),

              SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Jogos',
                    style: TextStyle(fontWeight: FontWeight(100), fontSize: 20, color: const Color.fromARGB(255, 72, 39, 151)),
                  ),
                  SizedBox(width: 20),
                  Text(
                    'Música',
                    style: TextStyle(fontSize: 21, color: const Color.fromARGB(255, 168, 8, 144)),
                  ),
                  SizedBox(width: 20),
                  Text(
                    'Série',
                    style: TextStyle(fontSize: 22, color: const Color.fromARGB(255, 220, 110, 14)),
                  ),
                ],
              ),

              SizedBox(height: 10),

              Text(
                '2026 - Vamos nessa!',
                style: TextStyle(fontSize: 25, color: const Color.fromARGB(255, 100, 98, 95)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
