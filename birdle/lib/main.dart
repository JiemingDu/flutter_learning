import 'package:flutter/material.dart';

// main is the entry point of the program. Important to note that for frontend unlike backend/sequential dev, main just stars the engine,
// and hands it to the root widget. After that, main is effective done. The engine owns the event loop and calls into the dart code only when it needs something.
void main() {
  // runApp method is part of the flutter SDK, and takes a widget as an argument. MainApp is the root widget of the app.
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  // within this app, there is a build method that returns another widget called MaterialApp.
  //This is core of flutter: a composition of widgets that make up a tree structure called the widget tree.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('huh!'),
        ),
      ),
    );
  }
}
