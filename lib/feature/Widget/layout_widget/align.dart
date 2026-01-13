import 'package:flutter/material.dart';

class AlignWidget extends StatelessWidget {
  const AlignWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 200,
          width: 200,
          color: Colors.blue,
          child: const Align(
            //alignment: Alignment.centerLeft,

            //Note (x,y) (-1 to 1)
            alignment: Alignment(0.8, -0.8),
            child: FlutterLogo(
              size: 50,
            ),
          ),
        ),
      ),
    );
  }
}