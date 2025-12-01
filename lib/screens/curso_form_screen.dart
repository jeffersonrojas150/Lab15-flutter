import 'package:flutter/material.dart';
import '../models/curso.dart';
import '../database/db_helper.dart';

class CursoFormScreen extends StatefulWidget {
  final Curso? curso;

  const CursoFormScreen({super.key, this.curso});

  @override
  State<CursoFormScreen> createState() => _CursoFormScreenState();
}

class _CursoFormScreenState extends State<CursoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _nombreController = TextEditingController();
  final _profesorController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _duracionController = TextEditingController();
  
  String _nivelSeleccionado = 'Básico';
  final List<String> _niveles = ['Básico', 'Intermedio', 'Avanzado'];

  @override
  void initState() {
    super.initState();
    if (widget.curso != null) {
      _nombreController.text = widget.curso!.nombre;
      _profesorController.text = widget.curso!.profesor;
      _descripcionController.text = widget.curso!.descripcion;
      _duracionController.text = widget.curso!.duracion;
      _nivelSeleccionado = widget.curso!.nivel;
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _profesorController.dispose();
    _descripcionController.dispose();
    _duracionController.dispose();
    super.dispose();
  }

  Future<void> _guardarCurso() async {
    if (_formKey.currentState!.validate()) {
      final curso = Curso(
        id: widget.curso?.id,
        nombre: _nombreController.text,
        profesor: _profesorController.text,
        descripcion: _descripcionController.text,
        duracion: _duracionController.text,
        nivel: _nivelSeleccionado,
      );

      if (widget.curso == null) {
        await DBHelper().insertCurso(curso);
      } else {
        await DBHelper().updateCurso(curso);
      }

      if (mounted) Navigator.pop(context, true); 
    }
  }

  Widget _crearInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.teal.shade800),
          prefixIcon: Icon(icon, color: Colors.teal),
          filled: true,
          fillColor: Colors.teal.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.teal, width: 2),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return 'Este campo es requerido';
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.curso == null ? 'Nuevo Curso' : 'Editar Curso'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Información del Curso',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
              ),
              const SizedBox(height: 20),
              
              _crearInput(
                controller: _nombreController,
                label: 'Nombre del Curso',
                icon: Icons.school_outlined,
              ),
              _crearInput(
                controller: _profesorController,
                label: 'Profesor',
                icon: Icons.person_outline,
              ),
              
              Row(
                children: [
                  Expanded(
                    child: _crearInput(
                      controller: _duracionController,
                      label: 'Duración',
                      icon: Icons.timer_outlined,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _nivelSeleccionado,
                          icon: const Icon(Icons.arrow_drop_down, color: Colors.teal),
                          isExpanded: true,
                          items: _niveles.map((String nivel) {
                            return DropdownMenuItem<String>(
                              value: nivel,
                              child: Row(
                                children: [
                                  const Icon(Icons.bar_chart, color: Colors.teal, size: 20),
                                  const SizedBox(width: 8),
                                  Text(nivel, style: TextStyle(color: Colors.teal.shade900)),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (newValue) => setState(() => _nivelSeleccionado = newValue!),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              _crearInput(
                controller: _descripcionController,
                label: 'Descripción detallada',
                icon: Icons.description_outlined,
                maxLines: 4,
              ),

              const SizedBox(height: 30),
              
              ElevatedButton(
                onPressed: _guardarCurso,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                  shadowColor: Colors.teal.withOpacity(0.5),
                ),
                child: const Text(
                  'GUARDAR CAMBIOS',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}