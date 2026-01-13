import 'package:flutter/material.dart';

class AspectratioWidget extends StatelessWidget {
  const AspectratioWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Colors.blue,
          alignment: Alignment.center,
          width: 100,
          height: 100,
          child: AspectRatio(aspectRatio:   2,
            child: Container(
              color: Colors.red,
            ),
          ),
        
        ),
      ),
    );
  }
}