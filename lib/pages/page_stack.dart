import 'package:flutter/material.dart';

class PageStack extends StatelessWidget {
  const PageStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: Text("Page List View"),
        ),

        body: Stack(
          children: [
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.green,
            ),

            Container(
              width: 150,
              height: 100,
              color: Colors.red,
            ),

            Container(
              width: 100,
              height: 100,
              color: Colors.blue,
            ),
          ],
        )

    );
  }
}