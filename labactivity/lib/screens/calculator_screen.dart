import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String title = 'Calculator';
  int counter = 0;

  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();
  double result = 0;
  

  @override
  void initState() {
    title = 'Calculator';
    number1.text = '0';
    number2.text ='0';
    super.initState();
  }

  void addNumbers(){
    setState(() {
      result = double.parse(number1.text) + double.parse(number2.text);
    });
  }

  void subtractNumbers(){
    setState(() {
      result = double.parse(number1.text) - double.parse(number2.text);
    });
  }

  void multiplyNumbers(){
    setState(() {
    result = double.parse(number1.text) * double.parse(number2.text); 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: Text(title)),
            SizedBox(height: 20),
            TextField(controller: number1, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red),),    
            SizedBox(height: 20),
            TextField(controller: number2,  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red),),
            SizedBox(height: 20),
            ElevatedButton(onPressed: (){
                addNumbers();
            }, 
            
            child: Text('Add Number'),
            ),
            SizedBox(height: 20),
                        ElevatedButton(onPressed: (){
                subtractNumbers();
            }, 

            child: Text('Subtract Number'),
            ),
            SizedBox(height: 20),
                        ElevatedButton(onPressed: (){
                multiplyNumbers();
            }, 

            child: Text('Multiply Number'),
            ),
            SizedBox(height: 20),
            Text('Total: $result'),
          ],
        ),
    );
  }
}

