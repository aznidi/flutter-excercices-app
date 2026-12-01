import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: false,
        title: const Text(
          'Home',
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          iconSize: 30,
          color: Colors.white,
          onPressed: () {},
        ),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              const Text(
                'Demo Stateless',
                style: TextStyle(fontSize: 35, color: Colors.red),
              ),
              const SizedBox(height: 40),
              const Text(
                'Bonjour',
                style: TextStyle(fontSize: 35, color: Colors.red),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  print('Okaaaaaaaaay !');
                },
                child: const Icon(
                  Icons.update,
                  size: 45,
                  color: Colors.blue,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Go Back'),
              )
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Okeeeeeeey 1');
        },
        child: const Icon(Icons.backspace_rounded, size: 35),
      ),
    );
  }
}
