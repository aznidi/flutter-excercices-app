
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Media extends StatelessWidget {
  const Media({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: false,
        title: Row(
          children: [
            Icon(Icons.image, size: 45, color: Colors.red,),
            SizedBox(width: 40,),
            Text(
              'Media',
              style: TextStyle(
                fontSize: 28,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(35),
          child: Column(
            children: [
              Text("Image from assets", style: TextStyle(fontSize: 25, color: Colors.amber),),
              SizedBox(height: 15,),
              Image.asset("assets/image.png", width: 300, height: 150,),
              SizedBox(height: 15,),
              Text("Image from network", style: TextStyle(fontSize: 25, color: Colors.amber),),
              SizedBox(height: 15,),
              Image.network(
                  'https://docs.flutter.dev/assets/images/dash/dash-fainting.gif',
                width: 350,
                height: 150,

              ),
              Text("Image from memory", style: TextStyle(fontSize: 25, color: Colors.amber),),
              SizedBox(height: 15,),
              FutureBuilder<Uint8List>(
                future: rootBundle.load('assets/image.png').then(
                      (data) => data.buffer.asUint8List(),
                ),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return Image.memory(
                      snapshot.data!,
                      width: 350,
                      height: 150,
                    );
                  }

                  return const CircularProgressIndicator();
                },
              ),
              Text("Image from file", style: TextStyle(fontSize: 35, color: Colors.amber),),
              SizedBox(height: 30,),
              Image.file(
                File('/storage/emulated/0/Download/Image.png'),
                width: 350,
                height: 150,
                errorBuilder: (context, error, stackTrace) {
                  return Text('Error: $error');
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}
