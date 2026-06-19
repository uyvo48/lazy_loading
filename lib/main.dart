import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'feature/dragonball/presentation/bloc/dragonball_bloc.dart';
import 'feature/dragonball/presentation/screen/dragonball_screen.dart';
import 'indejection_contanter.dart';

void main() {
  dragonDi();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DragonBallBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const DragonBallScreen(),
      ),
    );
  }
}
