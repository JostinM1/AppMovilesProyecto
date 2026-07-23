import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/battery_model.dart';
import '../models/assignment_model.dart';

class InventarioProvider extends ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  List<BatteryModel> baterias = [];
  bool isLoading = true;

  InventarioProvider() {
    cargarBaterias();
  }

  Future<void> cargarBaterias() async {
    try {
      var snapshot = await _db.collection('baterias').get();
      print("🔍 DOCUMENTOS ENCONTRADOS EN FIREBASE: ${snapshot.docs.length}");

      baterias = snapshot.docs
          .map((doc) => BatteryModel.fromMap(doc.data(), doc.id))
          .toList();

      print("✅ BATERIAS CARGADAS EXITOSAMENTE: ${baterias.length}");
      isLoading = false;
      notifyListeners();
    } catch (e) {
      print("🚨 ERROR FATAL AL CARGAR BATERÍAS: $e");
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> asignarBateria(AssignmentModel asignacion) async {
    try {
      await _db.collection('asignaciones').add(asignacion.toMap());
      return true;
    } catch (e) {
      print("Error al asignar: $e");
      return false;
    }
  }
}
