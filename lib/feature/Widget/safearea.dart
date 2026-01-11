import 'package:flutter/material.dart';

class SafeAreaWidget extends StatelessWidget {
  const SafeAreaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // child: ListView.builder(
        //   padding: const EdgeInsets.all(16),
        //   itemCount: 100,
        //   itemBuilder: (context, index) {
        //     return const ListTile(
        //       leading: Icon(Icons.person),
        //       title: Text('Item'),
        //       subtitle: Text('Subtitle'),
        //     );
        //   },
        // ),
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => ListTile(
                    leading: Icon(Icons.person),
                    title: Text('Item $index'),
                    subtitle: Text('Subtitle for item $index'),
                  ),
                  childCount: 100,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
