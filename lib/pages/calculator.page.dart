import 'package:app_1_flutter/pages/home1.page.dart';
import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});


  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {

  double _op1 = 0;
  double _op2 = 0;
  double _res = 0;
  String _error = "";

  final TextEditingController _controller = new TextEditingController();
  final TextEditingController _controller2 = new TextEditingController();

  void add(){
    setState(() {
      _res = _op1 + _op2;
    });
  }

  void sub(){
    setState(() {
      _res = _op1 - _op2;
    });
  }
  void mul(){
    setState(() {
      _res = _op1 * _op2;
    });
  }
  void div(){
    setState(() {
      if(_op2 == 0){
        _error = "Division By zero error";
        return;
      }
      _res = _op1 / _op2;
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
            Icon(Icons.calculate, size: 45, color: Colors.red,),
            SizedBox(width: 40,),
            Text(
              'Calculator',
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
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Taper un 1er nombre"
                ),
                maxLength: 15,
                style: TextStyle(fontSize: 30, color: Colors.blue),
                onChanged: (text){
                  _op1 = double.parse(text);
                },
              ),
              SizedBox(height: 35,),
              TextField(
                controller: _controller2,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Taper un 2eme nombre"
                ),
                maxLength: 15,
                style: TextStyle(fontSize: 30, color: Colors.blue),
                onChanged: (text){
                  _op2 = double.parse(text);
                },
              ),

              SizedBox(height: 35,),
              Row(
                children: [
                  SizedBox(width: 20,),
                  ElevatedButton(
                      onPressed: add,
                      child: Text("+", style: TextStyle(fontSize: 30, color: Colors.blue),)
                  ),
                  SizedBox(width: 20,),
                  ElevatedButton(
                      onPressed: sub,
                      child: Text("-", style: TextStyle(fontSize: 30, color: Colors.blue),)
                  ),
                  SizedBox(width: 20,),
                  ElevatedButton(
                      onPressed: mul,
                      child: Text("*", style: TextStyle(fontSize: 30, color: Colors.blue),)
                  ),
                  SizedBox(width: 20,),
                  ElevatedButton(
                      onPressed: div,
                      child: Text("/", style: TextStyle(fontSize: 30, color: Colors.blue),)
                  ),
                  
                ],
              ),
              SizedBox(height: 50,),
              Center(
                child: Text("$_res",  style: TextStyle(fontSize: 30, color: Colors.blue)),
              ),
              Center(
                child: Text(_error,  style: TextStyle(fontSize: 30, color: Colors.red)),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SecondHomeScreen(res: '$_res')));
                },
                child: Text('Go Back'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
