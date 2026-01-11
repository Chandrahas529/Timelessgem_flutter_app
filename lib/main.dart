import 'package:flutter/material.dart';
import 'package:timelessgem/MainLayout.dart';
import 'package:provider/provider.dart';
import 'package:timelessgem/Providers/MenuIndexProvider.dart';
import 'package:timelessgem/core/ApiConfig.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChangeNotifierProvider(
        create: (context) => Menuindexprovider(),
          child: Mainlayout()
      )
    );
  }
}