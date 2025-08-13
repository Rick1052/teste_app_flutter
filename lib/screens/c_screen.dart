import 'package:flutter/material.dart';
import 'package:pratica_nav_aula04/screens/b_screen.dart';
import 'package:pratica_nav_aula04/components/custom_app_bar.dart';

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
      appBar: CustomAppBar(
        title: 'Tela C',
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged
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