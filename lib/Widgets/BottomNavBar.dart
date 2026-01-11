import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:provider/provider.dart';
import 'package:timelessgem/Providers/MenuIndexProvider.dart';

class Bottomnavbar extends StatelessWidget {
  const Bottomnavbar({super.key});
  @override
  Widget build(BuildContext context){
    return Container(
      color: Colors.black,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 8
        ),
        child: GNav(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 12,vertical: 12),
          backgroundColor: Colors.black,
          color: Colors.white,        // inactive icon/text color
          activeColor: Colors.white, // active icon/text color
          tabBackgroundColor: Colors.grey.shade800,
          gap: 8,
          iconSize: 30,
          haptic: true,
          selectedIndex: Provider.of<Menuindexprovider>(context).getIndex(),
          onTabChange: (value){
            Provider.of<Menuindexprovider>(context,listen: false).setIndex(value);
          },
          tabs: const [
            GButton(
              icon: Icons.home,
              text: "Home",
            ),
            GButton(
              icon: Icons.search,
              text: "Search",
            ),
            GButton(
              icon: Icons.info,
              text: "About us",
            ),
            GButton(icon: Icons.contact_page,
              text: "Contact us",
            )
          ],
        ),
      ),
    );
  }
}