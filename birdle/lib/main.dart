import 'package:flutter/material.dart';
import 'game.dart';

// main is the entry point of the program. Important to note that for frontend unlike backend/sequential dev, main just starts the engine,
// and hands it to the root widget. After that, main is effectively done. The engine owns the event loop and calls into the dart code only when it needs something.
void main() {
  // runApp method is part of the flutter SDK, and takes a widget as an argument. MainApp is the root widget of the app.
  runApp(const MainApp());
}

// a stateless widget doesnt have any interal changeable state. All the information it needs to render, like URL for a image widget, or a
// string for a text widget, is passed in as parameters to the constructor of the widget. It is passed in when the widget is created.
// Widgets are immutable, so the properties can never change. Whenever information is changed, the old widget is destroyed and a new widget is created with the new info.
// under the hood, widgets are blueprints for flutter to follow and build elements

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  // within this app, there is a build method that returns another widget called MaterialApp.
  // This is core of flutter: a composition of widgets that make up a tree structure called the widget tree.

  @override
  // every widget has a build method that returns another widget. the build method describes what the UI for that widget should look like, doing so in terms of other
  //built-in widgets. It is called by flutter, that also passes in a BuildContext, which is an object that contains information about where the widget is in the widget tree
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // scaffold is a convenience widget that provides a default app bar, title, drawer, etc.
      home: Scaffold(
        appBar: AppBar(
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text('Birdle'),
          ),
        ),
        body: Center(
          child: GamePage(),
        ),
      ),
    );
  }
}

class Tile extends StatelessWidget {
  const Tile(this.letter, this.hitType, {super.key});

  final String letter;
  final HitType hitType;

  // Tile widget contains three of the most common core widgets: Container, Center, and Text.
  // - Container: a convenience widget that wraps several core styling styling widgets into one, including
  // Padding, coloredBox, SizedBox, and decoratedBox.

  // The finished UI will have 25 tiles widgets. As such, we should have an explicit size for each tile. To do so, we use the width and height properties of container.

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: 60,
      // to add a border to the container, we use the decoration property
      decoration: BoxDecoration(
        border: Border.all(
          color: switch (hitType) {
            HitType.hit => Colors.green,
            HitType.miss => Colors.grey,
            HitType.partial => Colors.yellow,
            _ => Colors.white,
          },
        ),
      ),
      child: Center(
        child: Text(
          letter.toUpperCase(),
          style: Theme.of(context)
              .textTheme
              .titleLarge, // even if there is no theme, flutter will create a default one, so this will never be null
        ),
      ),
    );
  }
}

class GamePage extends StatelessWidget {
  GamePage({super.key});

  // This manages game logic, and is out of scope for this lesson.
  final Game _game = Game();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5.0,
        children: [
          for (final guess in _game.guesses)
            Row(
              spacing: 5.0,
              children: [
                for (final letter in guess)
                  Tile(letter.char, letter.type),
              ],
            ),
        ],
      ),
    );
  }
}
