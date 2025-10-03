import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Floating App Bar',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The CustomScrollView allows us to have a scrolling view that can
      // contain different types of scrollable widgets, called "slivers".
      body: CustomScrollView(
        slivers: <Widget>[
          // The SliverAppBar gives us the floating app bar effect.
          // `floating: true` makes the app bar reappear as soon as you scroll
          // back up. `pinned: true` would keep a small app bar visible at all
          // times. `snap: true` makes the app bar snap into view.
          const SliverAppBar(
            floating: true,
            pinned: true,
            snap: false,
            expandedHeight: 200.0,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Floating App Bar'),
            ),
          ),
          // This SliverList displays the list of items.
          SliverList.builder(
            itemBuilder: (context, index) => ListTile(
              title: Text('Item #$index'),
            ),
            // Builds 50 ListTiles
            itemCount: 50,
          ),
        ],
      ),
    );
  }
}
