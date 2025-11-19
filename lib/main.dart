import 'package:data/theme/style.dart';
import 'package:data/utils/httphelper.dart';
import 'package:data/models/quotes.dart';
import 'package:data/utils/preferences.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //Hey Android! Hey iOS! are you ready to deal with me yet?
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: lightScheme, textTheme: textTheme),
      darkTheme: ThemeData(colorScheme: darkScheme, textTheme: textTheme),
      home: const HomeApp(),
    );
  }
}

class HomeApp extends StatefulWidget {
  const HomeApp({super.key});

  @override
  State<HomeApp> createState() => _HomeAppState();
}

class _HomeAppState extends State<HomeApp> {
  Future<List>? data; //this is a State variable that holds a Future
  int selectedId = 0;

  @override
  void initState() {
    //initState cannot be async
    getData();
    super.initState();
  }

  void getData() async {
    // async stuff here would be ok
    int id = await getFav();

    setState(() {
      //setState cannot be async
      selectedId = id;
      data = HttpHelper.getQuotes();
    });
  }

  @override
  Widget build(BuildContext context) {
    Color iconColor = Theme.of(context).colorScheme.inversePrimary;
    Color titleColor = Theme.of(context).colorScheme.primary;
    Color selectedColor = Theme.of(context).colorScheme.error;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('App Title $selectedId'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.more_vert,
              color: Theme.of(context).colorScheme.primary,
              size: 30,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: FutureBuilder<List>(
          future: data,
          builder: (BuildContext context, AsyncSnapshot<List> snapshot) {
            //build the widgets
            if (snapshot.hasData) {
              //good to go
              return ListView.builder(
                itemCount: snapshot.data!.length, //number of items
                itemBuilder: (context, index) {
                  Quote q = snapshot.data![index];
                  return ListTile(
                    key: ValueKey<int>(q.id),
                    leading: IconButton(
                      onPressed: () {
                        setFav(q.id); //for next load of the app
                        setState(() {
                          selectedId = q.id; //current ui update
                        });
                      },
                      icon: Icon(
                        Icons.format_quote,
                        size: 40,
                        color: q.id == selectedId ? selectedColor : iconColor,
                      ),
                    ),
                    title: Text(
                      q.author,
                      style: TextStyle(
                        color: q.id == selectedId ? selectedColor : titleColor,
                      ),
                    ),
                    subtitle: Text(q.text),
                  );
                },
              );
            } else if (snapshot.hasError) {
              //Exception
              return Text(
                'Works fine on my machine.',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              );
            } else {
              //loading
              return Center(
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.error,
                    strokeWidth: 10,
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
