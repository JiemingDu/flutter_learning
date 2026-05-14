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
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      height: 60,
      width: 60,
      // to add a border to the container, we use the decoration property
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        color: switch (hitType) {
          HitType.hit => Colors.green,
          HitType.miss => Colors.grey,
          HitType.partial => Colors.yellow,
          _ => Colors.white,
        },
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

class GamePage extends StatefulWidget {
  GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  // This manages game logic, and is out of scope for this lesson.
  final Game _game = Game();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          for (final guess in _game.guesses)
            Padding(
              padding: const EdgeInsets.only(bottom: 5.0),
              child: Row(
                children: [
                  for (final letter in guess)
                    Padding(
                      padding: const EdgeInsets.only(right: 5.0),
                      child: Tile(letter.char, letter.type),
                    ),
                ],
              ),
            ),
          GuessInput(
            onSubmitGuess: (String guess) {
              setState(() {
                _game.guess(guess);
              });
            },
          ),
        ],
      ),
    );
  }
}

class GuessInput extends StatelessWidget {
  GuessInput({super.key, required this.onSubmitGuess});

  final Function(String) onSubmitGuess;

  // a controller is an object that sits outside the widget and gives us programmatic access to the widget's internal state.
  // Its like a TV remote. the TV (texfield) manages its own state but the remote (controller) can read and change that state externally

  final TextEditingController _textEditingController =
      TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // expanded tells that child to fill all available space along the main axis (horiz for row, vert for column).
        // that hasnt been taken by other children. This makes the text field expand to fill the row
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              maxLength: 5,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(35)),
                ),
              ),
              controller:
                  _textEditingController, // used to clear, read, and modify the text field.
              autofocus: true, // only handles the very first focus
              focusNode: _focusNode,
              onSubmitted: (input) {
                // Submit the guess when the user presses Enter.
                final submitted = _textEditingController.text.trim();
                if (submitted.isNotEmpty) {
                  onSubmitGuess(submitted);
                }
                _textEditingController.clear();
                _focusNode
                    .requestFocus(); // after onSubmitted fires, flutter removes focus from the textfield.
                // FocusNode is an object that represents who currently has keyboard focus. You create one and attach it
                // to textfield. focusNode.requestFocus() tells flutter to give keyboard focus to the textfield,
                // which we call after clearing the controller
              },
            ),
          ),
        ),
        IconButton(
          onPressed: () {
            onSubmitGuess(_textEditingController.text.trim());
            _textEditingController.clear();
            _focusNode.requestFocus();
          },
          icon: const Icon(Icons.arrow_circle_up),
        ),
      ],
    );
  }
}
