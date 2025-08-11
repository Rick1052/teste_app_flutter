import 'package:flutter/material.dart';
import 'package:pratica_nav_aula04/screens/b_screen.dart';

class AScreen extends StatefulWidget {

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const AScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<AScreen> createState() => _AScreenState();
}

class _AScreenState extends State<AScreen> {
  int _contador = 0;

  void _somarContador() {
    setState(() {
      _contador++;
    });
  }

  void _subtrairContador() {
    setState(() {
      _contador--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tela A'),

        actions: [
          Row(
            children: [
              const Icon(Icons.light_mode),
              Switch(
                value: widget.isDarkMode,
                onChanged: widget.onThemeChanged,
              ),
              const Icon(Icons.dark_mode),
            ],
          ),
        ],        
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Tela A',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BScreen(
                    isDarkMode: widget.isDarkMode,
                    onThemeChanged: widget.onThemeChanged,
                  )),
                );
              },
              child: Row(
                mainAxisSize:
                    MainAxisSize.min, // Faz o botão ocupar só o necessário
                children: const [
                  Text('Tela B'),
                  // SizedBox(width: 8), // Espaço entre texto e ícone
                  Icon(Icons.navigate_next),
                ],
              ),
            ),

            SizedBox(height: 50),

            const Text('Contador: '),

            _contador < 20
              ? Text('$_contador')
              : const Text('Você chegou a 20!'),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    _subtrairContador();
                  },
                  child: Icon(Icons.remove),
                ),

                SizedBox(width: 20),

                FilledButton(
                  onPressed: () {
                    _somarContador();
                  },

                  style: _contador > 10
                    ? FilledButton.styleFrom(
                      backgroundColor: Colors.red, // Cor de fundo
                      foregroundColor: Colors.white, // Cor do texto e ícone
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ) : null,
                  
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
