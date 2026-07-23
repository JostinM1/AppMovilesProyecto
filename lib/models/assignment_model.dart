class AssignmentModel {
  String? id;
  String nombres;
  String apellidos;
  String cedula;
  String bateriaAsignada;

  AssignmentModel({
    this.id,
    required this.nombres,
    required this.apellidos,
    required this.cedula,
    required this.bateriaAsignada,
  });

  Map<String, dynamic> toMap() {
    return {
      'nombres': nombres,
      'apellidos': apellidos,
      'cedula': cedula,
      'bateriaAsignada': bateriaAsignada,
    };
  }
}
