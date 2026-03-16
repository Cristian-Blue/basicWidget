import 'package:all_wid/config/router/app_page.dart';
import 'package:all_wid/presentation/screens/index.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static final List<AppPage> pages = [
    AppPage(
      path: "/",
      title: "Inicio",
      description: "Pantalla principal",
      icon: Icons.home,
      builder: (context) => const Home(),
    ),
    AppPage(
      path: "button",
      title: "Botones",
      description: "Ejemplo de botones",
      icon: Icons.smart_button,
      builder: (context) => const ButtonScreen(),
    ),
    AppPage(
      path: "form",
      title: "Formulario",
      description: "Ejemplo de formularios",
      icon: Icons.list_alt,
      builder: (context) => const FormsScreen(),
    ),
    AppPage(
      path: "card",
      title: "Card",
      description: "Ejemplos de Card",
      icon: Icons.card_giftcard,
      builder: (context) => const CardScreen(),
    ),
    AppPage(
        path: "counter",
        title: "counter",
        description: "counter with provider",
        icon: Icons.abc,
        builder: (context) => const CounterScreen()),
    AppPage(
        path: "infinity",
        title: "infinity",
        description: "counter with provider",
        icon: Icons.abc,
        builder: (context) => const InfinityScreen())
  ];

  static Map<String, WidgetBuilder> get routes =>
      {for (var page in pages) page.path: page.builder};
}
