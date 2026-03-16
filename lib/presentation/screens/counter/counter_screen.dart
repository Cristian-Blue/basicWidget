import "package:all_wid/presentation/providers/counter_provider.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(nameView);
    final count = ref.watch(countChange);

    return Scaffold(
        body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Count:"),
          Text("$name"),
          Text("$count"),
          ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              ListTile(
                title: Text("Hola"),
              ),
              ListTile(
                title: Text("List"),
              )
            ],
          ),
          FloatingActionButton(
            onPressed: () {
              ref.read(countChange.notifier).update((state) => state + 1);
              ref.read(countChange.notifier).state++;
            },
            child: const Icon(Icons.plus_one),
          )
        ],
      ),
    ));
  }
}
