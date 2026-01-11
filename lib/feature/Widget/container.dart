import 'package:flutter/material.dart';

class ContainerWidget extends StatelessWidget {
  const ContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 200,
          width: 200,
          decoration: BoxDecoration(
            color: Colors.amber,
            border: Border.all(
              color: Colors.red,
              width: 4,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(
              color: const Color.fromARGB(255, 196, 81, 81).withOpacity(0.5),
              spreadRadius: 5,
              blurRadius: 7,
              offset: const Offset(0, 3), // changes position of shadow
            ),],
            backgroundBlendMode: BlendMode.darken,
            gradient: const LinearGradient(
              colors:[Colors.green,Color.fromARGB(255, 12, 12, 12)],
              begin: Alignment.topCenter,
              end : Alignment.bottomCenter,
            ),
            image: const DecorationImage(
              image: NetworkImage('https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bmF0dXJlfGVufDB8fDB8fHww&auto=format&fit=crop&w=500&q=60'),
              fit: BoxFit.fill,
              opacity:1,
              colorFilter: ColorFilter.mode(Colors.black, BlendMode.dstIn),
            ),
            
          ),
          child: const Center(
            child:SizedBox(
              height: 100,
              width: 100,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),
              ),
            )
          ),
        ),
      ),
    );
  }
}