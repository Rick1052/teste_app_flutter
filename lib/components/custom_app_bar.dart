import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const CustomAppBar({
    super.key,
    required this.title,
    required this.isDarkMode,
    required this.onThemeChanged
  });

  @override
  Widget build(BuildContext context){
    return AppBar(
      title: Text(title),

        actions: [
          Row(
            children: [
              const Icon(Icons.light_mode),
              Switch(
                value: isDarkMode,
                onChanged: onThemeChanged,
              ),
              const Icon(Icons.dark_mode),
            ],
          ),
        ],   
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}