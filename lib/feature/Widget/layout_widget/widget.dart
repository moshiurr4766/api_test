import 'package:flutter/material.dart';

class WidgetList extends StatelessWidget {
  const WidgetList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(





      //ConstraineBox
      body: SafeArea(
        child: ConstrainedBox(
          constraints: const BoxConstraints.expand(),
          child: Card(
            color: Colors.grey[200],
            child: Text("Hello World")),
        ),
      ),
    );
  }
}
