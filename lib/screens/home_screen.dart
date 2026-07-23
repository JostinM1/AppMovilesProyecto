import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/inventario_provider.dart';
import '../models/assignment_model.dart';
import '../models/battery_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombresController = TextEditingController();
  final _apellidosController = TextEditingController();
  final _cedulaController = TextEditingController();
  BatteryModel? _bateriaSeleccionada;

  // 🔴 Carga las baterías desde Firebase automáticamente al iniciar la pantalla
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<InventarioProvider>(context, listen: false).cargarBaterias();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<InventarioProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Asignación de Baterías'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: _nombresController,
                      decoration: const InputDecoration(labelText: 'Nombres'),
                      validator: (value) => value!.isEmpty ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _apellidosController,
                      decoration: const InputDecoration(labelText: 'Apellidos'),
                      validator: (value) => value!.isEmpty ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _cedulaController,
                      decoration: const InputDecoration(labelText: 'Cédula'),
                      keyboardType: TextInputType.number,
                      validator: (value) => value!.isEmpty ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<BatteryModel>(
                      decoration: const InputDecoration(
                        labelText: 'Seleccionar Batería',
                      ),
                      value: _bateriaSeleccionada,
                      items: provider.baterias.map((bateria) {
                        return DropdownMenuItem(
                          value: bateria,
                          child: Text(
                            '${bateria.nombre} (Stock: ${bateria.stock})',
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _bateriaSeleccionada = value;
                        });
                      },
                      validator: (value) =>
                          value == null ? 'Seleccione una batería' : null,
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final nuevaAsignacion = AssignmentModel(
                            nombres: _nombresController.text,
                            apellidos: _apellidosController.text,
                            cedula: _cedulaController.text,
                            bateriaAsignada: _bateriaSeleccionada!.nombre,
                          );

                          bool exito = await provider.asignarBateria(
                            nuevaAsignacion,
                          );

                          if (exito && mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Asignación guardada con éxito'),
                              ),
                            );
                            _nombresController.clear();
                            _apellidosController.clear();
                            _cedulaController.clear();
                            setState(() {
                              _bateriaSeleccionada = null;
                            });
                          }
                        }
                      },
                      child: const Text(
                        'Guardar Asignación',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
