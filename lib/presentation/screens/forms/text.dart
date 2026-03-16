import 'package:flutter/material.dart';

class TextScreen extends StatefulWidget {
  const TextScreen({super.key});

  @override
  State<TextScreen> createState() => _TextScreenState();
}

class _TextScreenState extends State<TextScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _lyricsController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();

  String? _selectedType;
  String? _selectedTone;
  bool _isFavorite = false;
  DateTime? _releaseDate;

  final List<String> optionsTone = ["Mayor", "Menor", "Sostenido"];
  final List<String> optionsType = ["Rock", "Pop", "Balada", "Jazz"];

  void _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _releaseDate = picked;
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      Map<String, dynamic> json = {
        "name": _nameController.text,
        "tone": _selectedTone ?? '',
        "lyrics": _lyricsController.text,
        "type": _selectedType ?? "",
        "favorite": _isFavorite,
        "release_date": _releaseDate?.toIso8601String() ?? "",
        "year": _yearController.text
      };

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Formulario enviado")),
      );
      print(json); // Aquí puedes ver los datos
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Por favor, complete los campos")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Nombre
              TextFormField(
                controller: _nameController,
                decoration:
                    const InputDecoration(labelText: "Nombre de la canción"),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Ingrese el nombre' : null,
              ),

              const SizedBox(height: 10),

              // Tipo (Dropdown)
              DropdownButtonFormField<String>(
                value: _selectedType,
                items: optionsType
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedType = val),
                decoration: const InputDecoration(labelText: "Tipo de canción"),
              ),

              const SizedBox(height: 10),

              // Tono (Dropdown)
              DropdownButtonFormField<String>(
                value: _selectedTone,
                items: optionsTone
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedTone = val),
                decoration: const InputDecoration(labelText: "Tono"),
              ),

              const SizedBox(height: 10),

              // Año (número)
              TextFormField(
                controller: _yearController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Año"),
              ),

              const SizedBox(height: 10),

              // Fecha (picker)
              Row(
                children: [
                  Expanded(
                    child: Text(_releaseDate == null
                        ? "Seleccione fecha de lanzamiento"
                        : "Fecha: ${_releaseDate!.toLocal()}".split(' ')[0]),
                  ),
                  ElevatedButton(
                    onPressed: _pickDate,
                    child: const Text("Elegir fecha"),
                  )
                ],
              ),

              const SizedBox(height: 10),

              // Favorito (Switch)
              SwitchListTile(
                value: _isFavorite,
                onChanged: (val) => setState(() => _isFavorite = val),
                title: const Text("¿Es tu favorita?"),
              ),

              const SizedBox(height: 10),

              // Letra
              TextFormField(
                controller: _lyricsController,
                maxLines: 5,
                decoration:
                    const InputDecoration(labelText: "Letra de la canción"),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Ingrese la letra' : null,
              ),

              const SizedBox(height: 20),

              // Botón guardar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.save),
                  label: const Text("Guardar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
