import 'package:flutter/material.dart';

class AppbarWidget extends StatelessWidget {
  const AppbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Bar Example'),
        leading: const Icon(Icons.menu_book_rounded),
        actions: [IconButton(onPressed:() {}, icon: Icon(Icons.abc))],
        backgroundColor: Colors.transparent,
        elevation: 4.0,
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
        ),
        flexibleSpace: SafeArea(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
            ),
          ),
        ),
   
      ),
      body: const Center(
        child: Text('This is the body of the app with an App Bar'),
      ),
    );
  }
}
