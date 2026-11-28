import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/seat_bloc.dart';
import 'screens/seat_selection_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SeatBloc(),
      child: MaterialApp(
        title: 'Cinema Seat Selection',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0F1117),
          useMaterial3: true,
        ),
        home: const SeatSelectionScreen(),
      ),
    );
  }
}
