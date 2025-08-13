import 'package:flutter/material.dart';
import 'package:pratica_nav_aula04/components/custom_app_bar.dart';

List<Item> _items = [
  Item(
    name: 'Carlos Henrique',
    description: 'Precisa de jarros para flores',
    uid: '1',
    data: '13/08/2025',
  ),
  Item(
    name: 'Jorge',
    description: 'Precisa de jarros para água',
    uid: '2',
    data: '11/08/2025',
  ),
];

class Task extends StatefulWidget {
  const Task({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<Task> createState() => _TaskState();
}

class _TaskState extends State<Task> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Home App',
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    return Scaffold(
      body: Column(
        children: [
          _subMenu(),
          Expanded(child: SafeArea(child: _buildMenuList())),
        ],
      ),
    );
  }

  Widget _buildMenuList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _items.length,
      separatorBuilder: (context, index) {
        return const SizedBox(height: 12);
      },
      itemBuilder: (context, index) {
        final item = _items[index];
        return _buildMenuItem(item: item);
      },
    );
  }

  Widget _buildMenuItem({required Item item}) {
    return LongPressDraggable<Item>(
      data: item,
      dragAnchorStrategy: pointerDragAnchorStrategy,
      // feedback: você pode usar um Container simples por enquanto
      feedback: Material(
        color: Colors.transparent, // para não ter fundo branco
        child: Container(
          width: 300, // largura do card (ajuste como quiser)
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: ListTile(
            title: Text(
              item.name,
              style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
            ),
            subtitle: Text(
              item.description,
              style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
            ),
            trailing: Text(
              item.data,
              style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
            ),
          ),
        ),
      ),
      child: Card(
        color: Theme.of(context).colorScheme.tertiaryContainer,
        child: ListTile(
          title: Text(item.name),
          subtitle: Text(item.description),
          trailing: Text(item.data),
        ),
      ),
    );
  }

  Widget _subMenu() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Padding(padding: EdgeInsets.all(20)),
          ElevatedButton.icon(
            onPressed: _showAddTaskDialog,
            icon: Icon(Icons.add),
            label: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  void _showAddTaskDialog() {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();
    final TextEditingController dateController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Adicionar Nova Tarefa'),
          content: Form(
            key: _formKey, // chave do formulário
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Nome'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, preencha o nome';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: descriptionController,
                  decoration: const InputDecoration(labelText: 'Descrição'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, preencha a descrição';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: dateController,
                  decoration: const InputDecoration(
                    labelText: 'Data (dd/mm/yyyy)',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, preencha a data';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  // Se todos os campos passarem na validação
                  setState(() {
                    _items.add(
                      Item(
                        name: nameController.text,
                        description: descriptionController.text,
                        data: dateController.text,
                        uid: DateTime.now().millisecondsSinceEpoch.toString(),
                      ),
                    );
                  });
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Adicionar'),
            ),
          ],
        );
      },
    );
  }
}

@immutable
class Item {
  const Item({
    required this.name,
    required this.description,
    required this.data,
    required this.uid,
  });
  final String name;
  final String description;
  final String data;
  final String uid;
}
