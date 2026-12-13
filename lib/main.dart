import 'package:flutter/material.dart';

import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

void main() {
  runApp(MonApplication());
}

class MonApplication extends StatelessWidget {
  MonApplication({Key? key}) : super(key: key);

  final EmissionController _controller = EmissionController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Streaming App MVC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.amber,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: HomePage(controller: _controller),
    );
  }
}
