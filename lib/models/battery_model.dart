class BatteryModel {
  String id;
  String nombre; // Ej: Bosch 12V
  int stock;

  BatteryModel({required this.id, required this.nombre, required this.stock});

  factory BatteryModel.fromMap(Map<String, dynamic> map, String id) {
    return BatteryModel(
      id: id,
      nombre: map['nombre'] ?? '',
      stock: map['stock'] ?? 0,
    );
  }
}
