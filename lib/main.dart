import 'package:material_ui/material_ui.dart';

import 'foodmenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '6806022510165',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  int number = 0;

  List<foodmenu> menu = [
    foodmenu("กะเพราไก่", " 50 "),
    foodmenu("กะเพราเป็ด", " 150 "),
    foodmenu("กะเพรากุ้ง", " 350 "),
    foodmenu("กะเพรากบ", " 750 "),
    foodmenu("กะเพราเก้ง", " 1,150 "),
  ];

  // void _incrementCounter() {
  //   setState(() {
  //     number++;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (BuildContext context, int index) {
            foodmenu food = menu[index];
            return ListTile(
              leading: Icon(Icons.food_bank),
              title: Text("เมนูที่ ${index + 1}"),
              subtitle: Text("${food.name}ราคา${food.price}บาท"),
            );
          },
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }

  List<Widget> getData(int countList) {
    List<Widget> data = [];

    data.add(
      const Text(
        'กดปุ่ม จำนวนกี่ครั้งแล้ว',
        style: TextStyle(fontSize: 30, color: Colors.red),
      ),
    );
    data.add(
      Text('$number', style: TextStyle(fontSize: 40, color: Colors.blue)),
    );

    // data.add(Text("เพิ่มข้อมุลที่ 1"));
    // data.add(Text("เพิ่มข้อมุลที่ 2"));
    // for (int i = 1; i <= countList; i++) {
    //   var menu = ListTile(
    //     title: Text(
    //       "เมนูที่ $i",
    //       style: TextStyle(fontSize: 25, color: Colors.green),
    //     ),
    //     subtitle: Text("รายละเอียดของเมนูนี้ที่ $i คือ"),
    //   );
    //   data.add(menu);
    // }
    return data;
  }
}
