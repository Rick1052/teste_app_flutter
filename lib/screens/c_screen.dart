import 'package:flutter/material.dart';
import 'package:pratica_nav_aula04/screens/b_screen.dart';

class CScreen extends StatefulWidget {

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const CScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged
  });

  @override
  State<CScreen> createState() => _CScreenState();
}

class _CScreenState extends State<CScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tela C'),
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
              'Tela C',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (context) => BScreen(
                      isDarkMode: widget.isDarkMode,
                      onThemeChanged: widget.onThemeChanged,
                    ),
                  )
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min, // Faz o botão ocupar só o necessário
                children: const [
                  Icon(Icons.navigate_before),
                  Text('Tela B'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
