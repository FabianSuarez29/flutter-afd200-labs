import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const WidgetsCatalogApp());
}

class WidgetsCatalogApp extends StatelessWidget {
  const WidgetsCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AFD-200 · Módulo 2: Widgets & UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CatalogHomePage(),
    );
  }
}

class CatalogHomePage extends StatefulWidget {
  const CatalogHomePage({super.key});

  @override
  State<CatalogHomePage> createState() => _CatalogHomePageState();
}

class _CatalogHomePageState extends State<CatalogHomePage> {
  bool _cupertinoSwitchActive = true;
  int _selectedChipIndex = 0;

  final List<String> _categories = const [
    'Material 3',
    'Cupertino',
    'Layouts',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Módulo 2: Catálogo de Widgets & UI'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Certificación AFD-200 · Widgets Declarativos',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ejemplo práctico con StatelessWidget, StatefulWidget, Card, ListView y control Cupertino.',
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: List.generate(_categories.length, (index) {
                      final isSelected = _selectedChipIndex == index;
                      return ChoiceChip(
                        label: Text(_categories[index]),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() {
                            _selectedChipIndex = index;
                          });
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.phone_iphone),
              title: const Text('Control CupertinoSwitch (iOS)'),
              subtitle: Text(
                'Categoría activa: ${_categories[_selectedChipIndex]}',
              ),
              trailing: CupertinoSwitch(
                value: _cupertinoSwitchActive,
                onChanged: (value) {
                  setState(() {
                    _cupertinoSwitchActive = value;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
