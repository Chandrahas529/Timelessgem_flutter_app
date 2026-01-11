import 'package:flutter/material.dart';
import 'package:timelessgem/Providers/MenuIndexProvider.dart';
import 'package:timelessgem/Screens/AboutScreen.dart';
import 'package:timelessgem/Screens/ContactScreen.dart';
import 'package:timelessgem/Screens/HomeScreen.dart';
import 'package:timelessgem/Screens/SearchScreen.dart';
import 'package:timelessgem/Widgets/BottomNavBar.dart';
import 'package:timelessgem/Widgets/TopAppBar.dart';
import 'package:provider/provider.dart';
class Mainlayout extends StatefulWidget{
  @override
  State<Mainlayout> createState() => _MainLayoutState();
}
class _MainLayoutState extends State<Mainlayout>{
  final List<Widget> items = const [
    Homescreen(),
    Searchscreen(),
    Aboutscreen(),
    Contactscreen()
  ];
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        toolbarHeight: 60,
        title: Topappbar()
      ),
      body: items[Provider.of<Menuindexprovider>(context).getIndex()],
      bottomNavigationBar: SafeArea(
        child:Bottomnavbar()
      ),
    );
  }
}