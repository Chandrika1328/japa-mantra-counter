import 'package:flutter/material.dart';
import 'package:mantracounterapp/provider/counter_provider.dart';
import 'package:mantracounterapp/screens/home_screen.dart';
import 'package:provider/provider.dart';

void main() async{


    WidgetsFlutterBinding.ensureInitialized(); 

    final provider = CounterProvider();
  await provider.loadData();  
  runApp(
    ChangeNotifierProvider.value(
     value: provider, 
      child: const MyApp(),
    )
  );
    
}

 class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mantra Counter App',
      debugShowCheckedModeBanner: false,
// ✅ new way
theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
  
),
      home:  MyHomePage(),
    );
  }
 }
 
