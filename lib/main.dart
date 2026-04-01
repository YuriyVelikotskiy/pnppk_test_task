import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pnppk_test_task/view/shell.dart';
import 'package:window_manager/window_manager.dart';

import 'models/io_dto.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();
  final double width = 420;
  final double height = 820;
  WindowOptions windowOptions = WindowOptions(
    size: Size(width , height),
    minimumSize: Size(width , height),
    maximumSize: Size(width , height),
    center: true,
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider.value(value: IODto())],
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Shell()
      ),
    );
  }
}
