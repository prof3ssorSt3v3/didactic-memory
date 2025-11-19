// Our data model for what a "quote" looks like

import 'dart:math';

class Quote {
  int id;
  String author;
  String text;

  Quote({required this.id, required this.author, required this.text});
  // Quote(id:7, author:'Steve', text:'Flutter rules!');

  Quote.fromMap(dataMap)
    : id = dataMap['id'] ?? Random().nextInt(1000) + 30,
      author = dataMap['author'] ?? 'unknown',
      text = dataMap['quote'] {
    //body of the function
    //create new props, change values etc
    //id = dataMap['id'];
    // author = dataMap['author'];
    // text = dataMap['quote'];
  }
}
