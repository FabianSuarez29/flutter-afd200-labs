import 'package:flutter/material.dart';

void main() {
  runApp(const StateManagementLabApp());
}

/// Estado compartido desacoplado (patrón ChangeNotifier, base de Provider).
class LabStudyState extends ChangeNotifier {
  int _completedLabs = 1;
  bool _strictSnippetsMode = true;

  int get completedLabs => _completedLabs;
  bool get strictSnippetsMode => _strictSnippetsMode;

  void incrementLabs() {
    if (_completedLabs < 5) {
      _completedLabs++;
      notifyListeners();
    }
  }

  void resetLabs() {
    _completedLabs = 0;
    notifyListeners();
  }

  void toggleSnippetsMode(bool value) {
    _strictSnippetsMode = value;
    notifyListeners();
  }
}

/// Propagación reactiva por el árbol de widgets usando InheritedNotifier.
class LabStateScope extends InheritedNotifier<LabStudyState> {
  const LabStateScope({
    super.key,
    required LabStudyState notifier,
    required super.child,
  }) : super(notifier: notifier);

  static LabStudyState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LabStateScope>();
    assert(scope != null, 'No se encontró LabStateScope en el contexto');
    return scope!.notifier!;
  }
}

class StateManagementLabApp extends StatefulWidget {
  const StateManagementLabApp({super.key});

  @override
  State<StateManagementLabApp> createState() => _StateManagementLabAppState();
}

class _StateManagementLabAppState extends State<StateManagementLabApp> {
  final LabStudyState _studyState = LabStudyState();

  @override
  void dispose() {
    _studyState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LabStateScope(
      notifier: _studyState,
      child: MaterialApp(
        title: 'AFD-200 · Módulo 3: Gestión de Estado',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        home: const StateDemoPage(),
      ),
    );
  }
}

class StateDemoPage extends StatefulWidget {
  const StateDemoPage({super.key});

  @override
  State<StateDemoPage> createState() => _StateDemoPageState();
}

class _StateDemoPageState extends State<StateDemoPage> {
  // Estado local / efímero controlado con setState
  int _localCounter = 0;

  @override
  Widget build(BuildContext context) {
    final sharedState = LabStateScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Módulo 3: Gestión de Estado'),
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
                    '1. Estado Local (setState)',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Ideal para estado efímero restringido a este widget.',
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Intentos locales: $_localCounter'),
                      FilledButton.tonal(
                        onPressed: () {
                          setState(() {
                            _localCounter++;
                          });
                        },
                        child: const Text('Sumar local'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '2. Estado Compartido (ChangeNotifier + InheritedNotifier)',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Desacopla la lógica de notificación de la vista (base de Provider).',
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Módulos completados: ${sharedState.completedLabs} / 5',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Modo simulacro (snippets)'),
                    value: sharedState.strictSnippetsMode,
                    onChanged: sharedState.toggleSnippetsMode,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      FilledButton(
                        onPressed: sharedState.incrementLabs,
                        child: const Text('Avanzar módulo'),
                      ),
                      OutlinedButton(
                        onPressed: sharedState.resetLabs,
                        child: const Text('Reiniciar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
