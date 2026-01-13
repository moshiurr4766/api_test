import 'dart:math' as math;

import 'package:api_test/core/const/icons_path.dart';
import 'package:flutter/material.dart';

class WidgetList extends StatelessWidget {
  const WidgetList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

// body: CarouselView(
//     scrollDirection: Axis.vertical,
//     itemExtent: double.infinity,
//     children: List<Widget>.generate(10, (int index) {
//       return Center(child: Text('Item $index'));
//     }),
//   ),


body: CarouselView.weighted(
    scrollDirection: Axis.horizontal,
    flexWeights: const <int>[1], // Or any positive integers as long as the length of the array is 1.
    children: List<Widget>.generate(10, (int index) {
      return Center(child: Text('Item $index'));
    }),
  ),


      // //Transform
      // body: SafeArea(
      //   child: Column(
      //     children: [
      //       Center(
      //         child: ColoredBox(
      //           color: Colors.transparent,
      //           child: Transform(
      //             alignment: Alignment.topLeft,
      //             transform: Matrix4.skewY(0.2)..rotateZ(-math.pi / 12.0),
      //             child: Container(
      //               padding: const EdgeInsets.all(8.0),
      //               color: const Color(0xFFE8581C),
      //               child: const Text('Apartment for rent!'),
      //             ),
      //           ),
      //         ),
      //       ),

      //       SizedBox(height: 10),

      //       Transform.rotate(
      //         angle: math.pi / 2.5,
      //         child: Icon(Icons.rotate_90_degrees_ccw),
      //       ),

      //       SizedBox(height: 10),

      //       Transform.translate(
      //         offset: Offset(50, 50),
      //         child: Icon(Icons.rotate_90_degrees_ccw),
      //       ),

      //       SizedBox(height: 10),

      //       Transform(
      //         transform: Matrix4.identity()..setEntry(3, 2, 0.01)..rotateX(0.6),
      //         child: Icon(Icons.rotate_90_degrees_ccw),
      //       ),
      //     ],
      //   ),
      // ),

      // //SizedBox
      // body: SafeArea(
      //   child: Center(
      //     child: Padding(
      //       padding: const EdgeInsets.all(32),
      //       child: Column(
      //         children: [
      //           SizedBox(
      //             height: 40,
      //             width: 100,
      //             child: ElevatedButton(onPressed: () {}, child: Text("data")),
      //           ),
      //           SizedBox(height: 10),
      //           SizedBox(
      //             height: 40,
      //             width:double.infinity,
      //             child: ElevatedButton(onPressed: () {}, child: Text("data")),
      //           )

      //         ],
      //       ),
      //     ),
      //   ),
      // ),

      // //OverflowBox class
      // //A widget that imposes different constraints on its child than it gets from its parent, possibly allowing the child to overflow the parent.

      // body: Column(
      //   mainAxisAlignment: MainAxisAlignment.center,
      //   children: [
      //     Center(
      //       child: Container(
      //         width: 100,
      //         height: 100,
      //         color: Theme.of(context).colorScheme.secondaryContainer,

      //         child: const OverflowBox(
      //           maxHeight: 200,
      //           maxWidth: 200,
      //           child: FlutterLogo(
      //             size: 200,
      //           ),
      //         ),
      //       ),
      //     )
      //   ],
      // ),

      // //Expanded
      // //A widget that expands a child of a Row, Column, or Flex so that the child fills the available space.
      // body: SafeArea(
      //   child: Center(
      //     child: Container(
      //       height: 200,
      //       width: double.infinity,
      //       color: Colors.blueAccent,
      //       child: Padding(
      //         padding: const EdgeInsets.all(16),
      //         child: Row(
      //           children: [
      //             Expanded(
      //               flex: 2,
      //               child: Container(
      //                 height: 50,
      //                 width: 50,
      //                 color: Colors.amber,
      //               ),
      //             ),
      //             SizedBox(width: 10),
      //             Container(
      //               height: 50,
      //               width: 50,
      //               color: const Color.fromARGB(255, 214, 213, 209),
      //             ),
      //             SizedBox(width: 10),

      //             Expanded(
      //               flex: 3,
      //               child: Container(
      //                 height: 50,
      //                 width: 50,
      //                 color: const Color.fromARGB(255, 158, 35, 72),
      //               ),
      //             ),
      //             SizedBox(width: 10),

      //             Container(
      //               height: 50,
      //               width: 50,
      //               color: const Color.fromARGB(255, 189, 117, 139),
      //             ),
      //           ],
      //         ),
      //       ),
      //     ),
      //   ),
      // ),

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
