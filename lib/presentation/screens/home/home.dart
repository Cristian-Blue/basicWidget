import 'package:all_wid/config/router/app_router.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      body: const Center(
        child: Text("Hola"),
      ),
      drawer: Drawer(
          child: ListView(
        children: AppRouter.pages.map((page) {
          final route = ModalRoute.of(context)?.settings.name;
          return ListTile(
            leading: Icon(page.icon),
            trailing: Icon(page.icon),
            title: Text(page.title),
            subtitle: Text(page.description),
            selected: route == page.path,
            onTap: () {
              Navigator.pop(context);
              if (route != page.path) {
                Navigator.pushNamed(context, page.path);
              }
            },
          );
        }).toList(),
      )),
    );
  }
}
