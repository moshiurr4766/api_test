import 'package:flutter/material.dart';

class StackWidget extends StatefulWidget {
  const StackWidget({super.key});

  @override
  State<StackWidget> createState() => _StackWidgetState();
}

class _StackWidgetState extends State<StackWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 200,
              width: 200,
              color: const Color.fromARGB(255, 243, 75, 33),
            ),
            Positioned(
              top: 20,
              left: 20,
              child: Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 175, 150, 148),
              ),
            ),
            Positioned(
              bottom: 120,
              right: -100,
              child: Container(
                height: 50,
                width: 50,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}