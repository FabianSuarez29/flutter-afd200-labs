import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// Cuando configures Firebase con `flutterfire configure`, descomenta estas líneas
// y agrega `firebase_core` en pubspec.yaml:
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Descomenta cuando hayas generado `firebase_options.dart`:
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  runApp(const FirebaseApiLabApp());
}

/// DTO simple para demostrar deserialización JSON desde una API REST.
class LabPostDto {
  final int id;
  final String title;
  final String body;

  const LabPostDto({
    required this.id,
    required this.title,
    required this.body,
  });

  factory LabPostDto.fromJson(Map<String, dynamic> json) {
    return LabPostDto(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? 'Sin título',
      body: json['body'] as String? ?? '',
    );
  }
}

class FirebaseApiLabApp extends StatelessWidget {
  const FirebaseApiLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AFD-200 · Módulo 4: Firebase & API REST',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const RestApiDemoPage(),
    );
  }
}

class RestApiDemoPage extends StatefulWidget {
  const RestApiDemoPage({super.key});

  @override
  State<RestApiDemoPage> createState() => _RestApiDemoPageState();
}

class _RestApiDemoPageState extends State<RestApiDemoPage> {
  Future<List<LabPostDto>>? _postsFuture;

  Future<List<LabPostDto>> _fetchSamplePosts() async {
    final uri = Uri.parse(
      'https://jsonplaceholder.typicode.com/posts?_limit=5',
    );
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Error HTTP ${response.statusCode} al consultar API REST');
    }

    final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((item) => LabPostDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  void _loadPosts() {
    setState(() {
      _postsFuture = _fetchSamplePosts();
    });
  }

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Módulo 4: Firebase & API REST'),
        actions: [
          IconButton(
            onPressed: _loadPosts,
            icon: const Icon(Icons.refresh),
            tooltip: 'Recargar datos REST',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Estado de Conectividad · AFD-200',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      '• API REST + JSON: Activa mediante paquete http y DTO.\n'
                      '• Firebase (Auth / Firestore): Listo para vincular con '
                      '`firebase_core`, `flutterfire configure` y `Firebase.initializeApp()`.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: FutureBuilder<List<LabPostDto>>(
                future: _postsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(
                      child: Text('Error al cargar: ${snapshot.error}'),
                    );
                  }
                  final posts = snapshot.data ?? const [];
                  return ListView.separated(
                    itemCount: posts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final post = posts[index];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(child: Text('${post.id}')),
                          title: Text(
                            post.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            post.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
