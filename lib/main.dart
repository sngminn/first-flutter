import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(title: const Text("단어장")),
        body: ListView.builder(
          itemCount: 20,
          itemBuilder: (context, index) {
            return ListTile(
              leading: const Icon(Icons.book),
              title: Text("단어 번호 $index"),
              trailing: const Icon(Icons.delete),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("단어를 추가하고 싶다!");
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
