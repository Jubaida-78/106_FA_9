import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: const MyHomePage(title: 'Column and Row Layout'),
    );
  }
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Colors.black,
        title: Center(child: Text(widget.title,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,children: [
              box('1',Colors.red),
              box('2',Colors.green),
              box('3',Colors.blue),
            ]),
            SizedBox(height:80),
            Container(
              alignment: Alignment.center,
              height: 80,width: 260,
              color: Colors.orange,
              child: Text('Large Container',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),

            ),
            SizedBox(height: 80),
            Row(mainAxisAlignment: MainAxisAlignment.center,children: [
              box('Left',Colors.purple,50,80,FontWeight.normal),
              SizedBox(width: 25),
              box('Right',Colors.teal,50,80,FontWeight.normal),
            ]),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
Widget box(String text,Color color,[double h=70,double w=70,FontWeight weight= FontWeight.bold])
{
  return Container(
  color: color,
  height: h,width: w,
  alignment: Alignment.center,
  child: Text(text,style:TextStyle(color: Colors.white,fontWeight: weight,),),
  );
}