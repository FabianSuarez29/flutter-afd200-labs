// Módulo 1: Asincronía (Futures y Streams)
Future<String> fetchExamResult() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Resultado simulacro: 90% aciertos';
}

Stream<int> countdownStream(int count) async* {
  for (int i = count; i > 0; i--) {
    await Future.delayed(Duration(milliseconds: 300));
    yield i;
  }
}

void main() async {
  print('--- Demostración de Asincronía ---');

  print('Cargando resultado del examen...');
  String result = await fetchExamResult();
  print(result);

  print('Iniciando temporizador de examen:');
  await for (int second in countdownStream(3)) {
    print('Tiempo restante: $second s');
  }
  print('¡Tiempo terminado!');
}
