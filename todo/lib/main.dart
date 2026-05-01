import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Todo list",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 156, 49, 14) 
      ),
      home: HomePage(),
    );
  }
}

class Task {
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ma todo list"), centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card( 
              elevation: 0, 
              child: Row(
                children: [
                  const Icon(Icons.check_box),
                  const SizedBox(width: 12,),
                  const Text(
                    "The title of my task ",
                    style: TextStyle(
                      fontSize: 18 ,
                      fontWeight: FontWeight.w600
                    ),
                  ),
                ],
              ),
             ),
             Card( 
              elevation: 0, 
              child: Row(
                children: [
                  const Icon(Icons.check_box),
                  const SizedBox(width: 12,),
                  const Text(
                    "The title of my task ",
                    style: TextStyle(
                      fontSize: 18 ,
                      fontWeight: FontWeight.w600
                    ),
                  ),
                ],
              ),
             ),
             Card( 
              elevation: 0, 
              child: Row(
                children: [
                  const Icon(Icons.check_box),
                  const SizedBox(width: 12,),
                  const Text(
                    "The title of my task ",
                    style: TextStyle(
                      fontSize: 18 ,
                      fontWeight: FontWeight.w600
                    ),
                  ),
                ],
              ),
             ),

             const SizedBox(height: 16,),

             Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: null,
                    decoration: const InputDecoration(
                      labelText: "Nouvelle tache ",
                      hintText: "Ex: Faire du sport ",
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => print("Nouvelle tache"),
                  )
               ),
               const SizedBox(width: 8,),
               FilledButton.icon(
                onPressed: () => print("Bouton appuyé"),
                icon: const Icon(Icons.add),
                label: Text("Ajouter"))
              ],
             )
          ],
        ),
      ),
    );
  }
}