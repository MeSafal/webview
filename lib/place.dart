import 'package:flutter/material.dart';

class placehold extends StatelessWidget {
  const placehold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            SizedBox(
              height: 350,
            ),
            Center(
              child: Text(
                "Ohh! We are sorry you ran out of usage limit.\n Please Contact your Developer",
                style: TextStyle(fontSize: 16),
              ),
            )
          ],
        ),
      ),
    );
  }
}
