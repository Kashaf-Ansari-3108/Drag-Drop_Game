import 'package:dragndrop_game/models/item_model.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<ItemModel> items = [];
  List<ItemModel> items2 = [];
  int score = 0;
  bool gameOver = false;

  @override
  void initState() {
    super.initState();
    initGame();
  }

  initGame() {
    gameOver = false;
    score = 0;
    items = [
      ItemModel(name: 'Google', value: 'google', icon: FontAwesomeIcons.google),
      ItemModel(
        name: 'Facebook',
        value: 'facebook',
        icon: FontAwesomeIcons.facebook,
      ),
      ItemModel(
        name: 'Twitter',
        value: 'twitter',
        icon: FontAwesomeIcons.twitter,
      ),
      ItemModel(
        name: 'Linked In',
        value: 'linkedin',
        icon: FontAwesomeIcons.linkedin,
      ),
      ItemModel(
        name: 'Instagram',
        value: 'instagram',
        icon: FontAwesomeIcons.instagram,
      ),
    ];
    items2 = List<ItemModel>.from(items);
    items.shuffle();
    items2.shuffle();
  }

  @override
  Widget build(BuildContext context) {
    if (items.length == 0) gameOver = true;
    return Scaffold(
      appBar: AppBar(
        title: Text('Drag&Drop Game', style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: 'Score: '),
                  TextSpan(
                    text: '$score',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                ],
              ),
            ),
            if (!gameOver)
              Row(
                children: [
                  Column(
                    children: items.map((item) {
                      return Container(
                        margin: EdgeInsets.all(8.0),
                        child: Draggable<ItemModel>(
                          data: item,
                          childWhenDragging: Icon(
                            item.icon,
                            color: Colors.grey,
                            size: 50,
                          ),
                          feedback: Icon(
                            item.icon,
                            color: Colors.red,
                            size: 50,
                          ),
                          child: Icon(item.icon, color: Colors.red, size: 50),
                        ),
                      );
                    }).toList(),
                  ),
                  Spacer(),
                  Column(
                    children: items2.map((item) {
                      return DragTarget<ItemModel>(
                        onAcceptWithDetails: (details) {
                          if (item.value == details.data.value) {
                            setState(() {
                              items.removeWhere(
                                (i) => i.value == details.data.value,
                              );
                              items2.removeWhere((i) => i.value == item.value);
                              score += 10;
                              item.accepting = false;
                            });
                          } else {
                            setState(() {
                              score -= 5;
                              item.accepting = false;
                            });
                          }
                        },
                        onLeave: (receivedItem) {
                          setState(() {
                            item.accepting = false;
                          });
                        },
                        onWillAcceptWithDetails: (receivedItem) {
                          setState(() {
                            item.accepting = true;
                          });
                          return true;
                        },
                        builder: (context, acceptedItems, rejectedItems) =>
                            Container(
                              color: item.accepting
                                  ? Colors.red.shade300
                                  : Colors.red,
                              height: 50,
                              width: 100,
                              alignment: Alignment.center,
                              margin: EdgeInsets.all(8.0),
                              child: Text(
                                item.name,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            if (gameOver)
              Text(
                'Game Over',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 24.0,
                ),
              ),
            if (gameOver)
              FilledButton(
                style: FilledButton.styleFrom(
                  textStyle: TextStyle(color: Colors.white),
                  backgroundColor: Colors.pink,
                ),
                onPressed: () {
                  initGame();
                  setState(() {});
                },
                child: Text('New Game'),
              ),
          ],
        ),
      ),
    );
  }
}
