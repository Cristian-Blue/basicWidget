import 'package:all_wid/presentation/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RadioScreen extends ConsumerStatefulWidget {
  const RadioScreen({super.key});

  @override
  ConsumerState<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends ConsumerState<RadioScreen> {
  // Estado local: Radios de género
  String _selectedGenre = "Rock";

  // Estado local: Checkboxes
  bool _guitar = false;
  bool _piano = false;
  bool _drums = false;
  bool _violin = false;

  void _submit() {
    List<String> instruments = [];
    if (_guitar) instruments.add("Guitarra");
    if (_piano) instruments.add("Piano");
    if (_drums) instruments.add("Batería");
    if (_violin) instruments.add("Violín");

    final data = {
      "genero": _selectedGenre,
      "instrumentos": instruments,
      "color": ref.read(selectedColorProvider),
    };

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Datos: $data")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = ref.watch(colorListProvider);
    final int selectedColor = ref.watch(selectedColorProvider);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("🎨 Selecciona un color:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: colors.length,
                itemBuilder: (context, index) {
                  return RadioListTile<int>(
                    title: Text("Color $index"),
                    value: index,
                    groupValue: selectedColor,
                    activeColor: colors[index],
                    onChanged: (value) {
                      ref
                          .read(selectedColorProvider.notifier)
                          .update((_) => value ?? 0);
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            const Text("🎵 Selecciona tu género favorito:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            RadioGroup(
                groupValue: _selectedGenre,
                onChanged: (String? value) {
                  setState(() => _selectedGenre = value!);
                },
                child: const Column(
                  children: [
                    RadioListTile<String>(
                      title: Text("Rock"),
                      value: "Rock",
                    ),
                    RadioListTile<String>(
                      title: Text("Pop"),
                      value: "Pop",
                    ),
                    RadioListTile<String>(
                      title: Text("Jazz"),
                      value: "Jazz",
                    ),
                  ],
                )),
            // Radios de género (mantengo con setState porque son locales)

            const SizedBox(height: 20),
            const Text("🎸 Instrumentos que tocas:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            // Checkboxes
            CheckboxListTile(
              title: const Text("Guitarra"),
              value: _guitar,
              onChanged: (val) => setState(() => _guitar = val!),
            ),
            CheckboxListTile(
              title: const Text("Piano"),
              value: _piano,
              onChanged: (val) => setState(() => _piano = val!),
            ),
            CheckboxListTile(
              title: const Text("Batería"),
              value: _drums,
              onChanged: (val) => setState(() => _drums = val!),
            ),
            CheckboxListTile(
              title: const Text("Violín"),
              value: _violin,
              onChanged: (val) => setState(() => _violin = val!),
            ),

            const SizedBox(height: 20),

            // Botón enviar
            Center(
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text("Enviar"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
