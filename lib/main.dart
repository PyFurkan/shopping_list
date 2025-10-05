import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Shopping List'),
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
  var sut = "Süt";
  var ekmek = "Ekmek";
  var yumurta = "Yumurta";
  var peynir = "Peynir";
  var domates = "Domates";

  var sutBool = false;
  var ekmekBool = false;
  var yumurtaBool = false;
  var peynirBool = false;
  var domatesBool = false;

  List<Map<String, dynamic>> items = [
    {"name": "Süt", "isBought": false},
    {"name": "Ekmek", "isBought": false},
    {"name": "Yumurta", "isBought": false},
    {"name": "Peynir", "isBought": false},
    {"name": "Domates", "isBought": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          CheckboxListTile(
              title: Text("$sut"),
              controlAffinity: ListTileControlAffinity.leading,
              value: sutBool,
              checkColor: Colors.white,
              activeColor: Colors.deepPurple,
              onChanged: (bool? status){
                setState(() {
                  sutBool = status!;
                });
              }
          ),
          CheckboxListTile(
              title: Text("$ekmek"),
              controlAffinity: ListTileControlAffinity.leading,
              value: ekmekBool,
              checkColor: Colors.white,
              activeColor: Colors.deepPurple,
              onChanged: (bool? status){
                setState(() {
                  ekmekBool = status!;
                });
              }
          ),
          CheckboxListTile(
              title: Text("$yumurta"),
              controlAffinity: ListTileControlAffinity.leading,
              value: yumurtaBool,
              checkColor: Colors.white,
              activeColor: Colors.deepPurple,
              onChanged: (bool? status){
                setState(() {
                  yumurtaBool = status!;
                });
              }
          ),
          CheckboxListTile(
              title: Text("$peynir"),
              controlAffinity: ListTileControlAffinity.leading,
              value: peynirBool,
              checkColor: Colors.white,
              activeColor: Colors.deepPurple,
              onChanged: (bool? status){
                setState(() {
                  peynirBool = status!;
                });
              }
          ),
          CheckboxListTile(
              title: Text("$domates"),
              controlAffinity: ListTileControlAffinity.leading,
              value: domatesBool,
              checkColor: Colors.white,
              activeColor: Colors.deepPurple,
              onChanged: (bool? status){
                setState(() {
                  domatesBool = status!;
                });
              }
          ),
          ElevatedButton(
            child: Text("Hepsini Sıfırla"),
            onPressed: (){
              setState(() {
                sutBool = false;
                yumurtaBool = false;
                ekmekBool = false;
                domatesBool = false;
                peynirBool = false;
              });
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index){
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 40,
                      child: Expanded(
                        child: CheckboxListTile(
                          title: Text("${items[index]["name"]}"),
                          controlAffinity: ListTileControlAffinity.leading,
                          value: items[index]["isBought"],
                          onChanged: (bool? status){
                            setState(() {
                              items[index]["isBought"] = status!;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 10.0),
            child: ElevatedButton(
              child: Text("Hepsini Sıfırla"),
              onPressed: (){
                setState(() {
                  for (var item in items){
                    item["isBought"] = false;
                  }
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
