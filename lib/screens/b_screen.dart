import 'package:flutter/material.dart';
import 'package:pratica_nav_aula04/screens/a_screen.dart';
import 'package:pratica_nav_aula04/screens/c_screen.dart';
import 'package:pratica_nav_aula04/components/custom_app_bar.dart';

class BScreen extends StatefulWidget {

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const BScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<BScreen> createState() => _BScreenState();
}

class _BScreenState extends State<BScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Tela B',
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Tela B',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AScreen(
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
                      Text('Tela A'),
                    ],
                  ),
                ),

                SizedBox(width: 25,),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CScreen(
                          isDarkMode: widget.isDarkMode,
                          onThemeChanged: widget.onThemeChanged,
                        ),
                      )
                    );
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min, // Faz o botão ocupar só o necessário
                    children: const [
                      Text('Tela C'),
                      Icon(Icons.navigate_next),
                    ],
                  ),
                ),

              ],
            ),

          ],
        ),
      ),
    );
  }
}
