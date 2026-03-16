import 'package:flutter_riverpod/flutter_riverpod.dart';

final nameView = Provider((ref) => "Nombre");

final countChange = StateProvider((ref) => 0);

final listBuild = StateProvider<List<String>>((ref) => ["Cristian", "Andres"]);
