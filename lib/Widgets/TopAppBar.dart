import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timelessgem/Pages/OrderList.dart';

class Topappbar extends StatefulWidget{
  @override
  State<Topappbar> createState() => _TopappbarState();
}

class _TopappbarState extends State<Topappbar> {
  bool showNotification = false;
  void initState() {
    checkOrders();
    super.initState();
  }

  void checkOrders() async{
    final prefs = await SharedPreferences.getInstance();
    List<String> orderList = prefs.getStringList('orderList') ?? [];
    if(orderList.isNotEmpty){
      showNotification = true;
    }
  }

  @override
  Widget build(BuildContext context){
    return Row(
      children: [
        Image.asset("assets/Images/logo.png",height: 40,width: 40,),
        SizedBox(width: 10,),
        Expanded(child: Text("TimelessCem Watches",style: TextStyle(fontSize: 22,color: Colors.white,fontWeight: FontWeight.w600),)),
        Stack(
            children: [
              IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> Orderlist()));
              }, icon: Icon(FontAwesomeIcons.bagShopping,color: Colors.lightBlueAccent,size: 30,)),
              if (showNotification)
                Positioned(
                  right: 10,
                  top: 8,
                  child: Container(
                    width: 15,
                    height: 15,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ]
        )
      ],
    );
  }
}