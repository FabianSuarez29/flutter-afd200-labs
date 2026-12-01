// Módulo 1: Sound Null Safety en Dart 3
void main() {
  print('--- Demostración de Sound Null Safety ---');

  // Variable no nula
  String username = 'Estudiante AFD-200';
  
  // Variable anulable (nullable)
  String? nullableNote;

  print('Usuario: $username');
  print('Nota inicial: ${nullableNote ?? "Sin nota asignada"}');

  // Operador de asignación si es nulo (??=)
  nullableNote ??= 'Nota de laboratorio completada';
  print('Nota actualizada: $nullableNote');

  // Llamada segura (?.)
  print('Longitud de la nota: ${nullableNote.length}');
}
