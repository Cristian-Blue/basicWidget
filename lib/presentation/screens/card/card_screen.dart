import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text("Card Sreen"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Card(
              elevation: 1.0,
              child: Padding(
                padding: EdgeInsets.fromLTRB(10, 5, 10, 10),
                child: Text("CARD UNO"),
              ),
            ),
            const Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                side: BorderSide(color: Colors.red),
              ),
              elevation: 2.0,
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("CARD DOS"),
              ),
            ),
            const Card(
              color: Colors.blue,
              elevation: 3.0,
              child: Padding(
                padding: EdgeInsets.all(3.0),
                child: Text("CArd text 3"),
              ),
            ),
            Card(
              clipBehavior: Clip.hardEdge,
              elevation: 5.0,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.network(
                    'https://picsum.photos/id/2/600/350',
                    height: 350,
                    fit: BoxFit.fill,
                    width: double.infinity,
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8.0)),
                    child: const Text(
                      "GOLAAA",
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
