class Curso {
  int? id;
  String nombre;
  String profesor;
  String descripcion;
  String duracion;
  String nivel;

  Curso({
    this.id,
    required this.nombre,
    required this.profesor,
    required this.descripcion,
    required this.duracion,
    required this.nivel,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'profesor': profesor,
      'descripcion': descripcion,
      'duracion': duracion,
      'nivel': nivel,
    };
  }

  factory Curso.fromMap(Map<String, dynamic> map) {
    return Curso(
      id: map['id'],
      nombre: map['nombre'],
      profesor: map['profesor'],
      descripcion: map['descripcion'],
      duracion: map['duracion'],
      nivel: map['nivel'],
    );
  }
}