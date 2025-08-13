import 'package:flutter/material.dart';

import 'package:pratica_nav_aula04/models/item_model.dart';
import 'package:pratica_nav_aula04/screens/widgets/item_list_card.dart';

import 'package:pratica_nav_aula04/components/custom_app_bar.dart';

class ItemListScreen extends StatelessWidget {

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const ItemListScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  // Dados simulados para lista 
  static final List<Item> _itens = [
    Item(
      id: 1,
      nome: 'La Violetera',
      preco: 4.49,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRucaFWGRFevNv-auyp74bnmzFewF1Dicj4uw&s',
      descricao: 'Sabor irresistível',
    ),
    Item(
      id: 2,
      nome: 'Oliveira',
      preco: 7.50,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRT9a1P19QcIE6gnxwyELXy2qPCwXckv0KJOQ&s',
      descricao: 'Qualidade no sabor',
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Tela A',
        isDarkMode: isDarkMode,
        onThemeChanged: onThemeChanged
      ),
      body: ListView.builder(
        itemCount: _itens.length,
        itemBuilder: (context, index){
          final item = _itens[index];

          return ItemListCard(
            item: item, 
            onTap: (){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Clicou no item: ${item.nome}'),)
              );
            },
          );
        },
      ),
    );
  }
}