import 'package:flutter/material.dart';

class WidgetList extends StatelessWidget {
  const WidgetList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Expanded
      //A widget that expands a child of a Row, Column, or Flex so that the child fills the available space.
      body: SafeArea(
        child: Center(
          child: Container(
            height: 200,
            width: double.infinity,
            color: Colors.blueAccent,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 50,
                      width: 50,
                      color: Colors.amber,
                    ),
                  ),
                  SizedBox(width: 10),
                  Container(
                    height: 50,
                    width: 50,
                    color: const Color.fromARGB(255, 214, 213, 209),
                  ),
                  SizedBox(width: 10),

                  Expanded(
                    flex: 3,
                    child: Container(
                      height: 50,
                      width: 50,
                      color: const Color.fromARGB(255, 158, 35, 72),
                    ),
                  ),
                  SizedBox(width: 10),

                  Container(
                    height: 50,
                    width: 50,
                    color: const Color.fromARGB(255, 189, 117, 139),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // //ConstraineBox
      // body: SafeArea(
      //   child: ConstrainedBox(
      //     constraints: const BoxConstraints.expand(),
      //     child: Card(
      //       color: Colors.grey[200],
      //       child: Text("Hello World")),
      //   ),
      // ),
    );
  }
}
