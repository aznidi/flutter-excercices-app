import 'package:flutter/material.dart';


class SecondHomeScreen extends StatefulWidget {
  const SecondHomeScreen({super.key, required this.res});

  final String res;

  @override
  State<SecondHomeScreen> createState() => _SecondHomeScreenState();
}

class _SecondHomeScreenState extends State<SecondHomeScreen> {

  int _counter = 0;

  void _increments(){
    setState(() {
      _counter++;
    });
  }

  void _decrements(){
    setState(() {
      _counter--;
    });
  }

  void _reset(){
    setState(() {
      _counter = 0 ;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: false,
        title: Row(
          children: [
            Icon(Icons.home, size: 45, color: Colors.red,),
            SizedBox(width: 40,),
            Text(
              'Home',
              style: TextStyle(
                fontSize: 28,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      drawer: Drawer(),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              Text(
                'Statefull Counter',
                style: TextStyle(fontSize: 35, color: Colors.red),
              ),
              Text(
                widget.res,
                style: TextStyle(fontSize: 35, color: Colors.red),
              ),
              SizedBox(height: 40),
              Text(
                '$_counter',
                style: const TextStyle(fontSize: 35, color: Colors.red),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: _increments,
                child: const Icon(
                  Icons.add,
                  size: 45,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 40,),
              ElevatedButton(
                onPressed: _decrements,
                child: const Icon(
                  Icons.remove,
                  size: 45,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 40,),
              ElevatedButton(
                onPressed: _reset,
                child: const Icon(
                  Icons.clear,
                  size: 45,
                  color: Colors.blue,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(10),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/home'),
                      child: const Text('Home'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/home1'),
                      child: const Text('Home 1'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/calculator'),
                      child: const Text('Calculator'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/media'),
                      child: const Text('Media'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/widgets'),
                      child: const Text('Widgets'),
                    ),
                  ],
                ),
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
