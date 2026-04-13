import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int tab = 0;

  List<double> aviator = [];
  List<String> foot = [];

  String aviatorSignal = "WAIT";
  String footSignal = "WAIT";

  void addAviator(double v){
    setState(() {
      aviator.insert(0, v);
      if(aviator.length > 20) aviator.removeLast();
      aviatorSignal = aviator.where((x)=>x<1.5).length>=4
        ? "🟢 ENTER SAFE"
        : "🔴 HIGH RISK";
    });
  }

  void addFoot(String s){
    setState(() {
      foot.insert(0, s);
      if(foot.length > 20) foot.removeLast();

      int over = foot.where((e){
        var p = e.split("-");
        return (int.parse(p[0]) + int.parse(p[1])) >= 3;
      }).length;

      footSignal = over>=3 ? "🟢 OVER" : "🔴 UNDER";
    });
  }

  void inputAviator(){
    TextEditingController c = TextEditingController();
    showDialog(context: context, builder: (_)=>AlertDialog(
      title: Text("Aviator"),
      content: TextField(controller: c, keyboardType: TextInputType.number),
      actions: [
        TextButton(onPressed: (){
          addAviator(double.tryParse(c.text)??1);
          Navigator.pop(context);
        }, child: Text("OK"))
      ],
    ));
  }

  void inputFoot(){
    TextEditingController c = TextEditingController();
    showDialog(context: context, builder: (_)=>AlertDialog(
      title: Text("Score 2-1"),
      content: TextField(controller: c),
      actions: [
        TextButton(onPressed: (){
          addFoot(c.text);
          Navigator.pop(context);
        }, child: Text("OK"))
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Yslahn Bet Pro")),
      body: tab==0 ? aviatorUI() : footUI(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tab,
        onTap: (i)=>setState(()=>tab=i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.flight), label: "Aviator"),
          BottomNavigationBarItem(icon: Icon(Icons.sports_soccer), label: "Foot"),
        ],
      ),
    );
  }

  Widget aviatorUI(){
    return Column(
      children: [
        SizedBox(height: 10),
        Text(aviatorSignal, style: TextStyle(fontSize: 22)),
        ElevatedButton(onPressed: inputAviator, child: Text("Add Result")),
        Expanded(child: ListView(children:
          aviator.map((e)=>Text("${e}x")).toList()
        ))
      ],
    );
  }

  Widget footUI(){
    return Column(
      children: [
        SizedBox(height: 10),
        Text(footSignal, style: TextStyle(fontSize: 22)),
        ElevatedButton(onPressed: inputFoot, child: Text("Add Score")),
        Expanded(child: ListView(children:
          foot.map((e)=>Text(e)).toList()
        ))
      ],
    );
  }
}
