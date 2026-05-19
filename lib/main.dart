import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Screens/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Add relevant providers here for state management
      ],
      child: MaterialApp(
        title: 'Health Tracker App',
        home: HomeScreen(),
        theme: ThemeData(primarySwatch: Colors.blue),
      ),
    );
  }
}
