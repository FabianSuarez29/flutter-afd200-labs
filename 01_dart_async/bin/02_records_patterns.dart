// Módulo 1: Records y Pattern Matching en Dart 3
void main() {
  print('--- Demostración de Records & Pattern Matching ---');

  // Record con campos posicionales y nombrados
  var studentScore = ('AFD-200', score: 88, passed: true);
  
  print('Examen: ${studentScore.$1}');
  print('Puntaje: ${studentScore.score}');
  print('Aprobado: ${studentScore.passed}');

  // Pattern Matching con Switch Expression
  String getGradeMessage((String, {int score, bool passed}) result) {
    return switch (result) {
      (_, score: >= 85, passed: true) => 'Excelente desempeño (Supera el umbral)',
      (_, score: >= 70, passed: true) => 'Aprobado (Certificado concedido)',
      _ => 'Reprobado (Requiere refuerzo)'
    };
  }

  print('Estado: ${getGradeMessage(studentScore)}');
}
