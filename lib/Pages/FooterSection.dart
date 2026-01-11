import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:timelessgem/Pages/TermsandConditionPage.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Footersection extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.black,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset("assets/Images/logo.png",height: 250,)),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text("Our social media links",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 25,color: Colors.white),),
                ),
                SizedBox(
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(FontAwesomeIcons.facebook,color: Colors.white,size: 35,),
                      Icon(FontAwesomeIcons.twitter,color: Colors.white,size: 35,),
                      Icon(FontAwesomeIcons.instagram,color: Colors.white,size: 35,),
                      Icon(FontAwesomeIcons.youtube,color: Colors.white,size: 35,),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text("Contact Us",style: TextStyle(fontSize: 25,color: Colors.white,fontWeight: FontWeight.w600),),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    Text("Email: support@timelessgems.com",style: TextStyle(fontSize: 20,color: Colors.white),),
                    Text("Phone: +91-800-123-4567 \n+91-800-234-9876",style: TextStyle(fontSize: 20,color: Colors.white),),
                    Text("Business Hours: Monday to Friday, 9 AM – 6 PM IST",style: TextStyle(fontSize: 20,color: Colors.white),),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text("Legal",style: TextStyle(fontSize: 25,color: Colors.white,fontWeight: FontWeight.w600),),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    Text("Privacy Policy",style: TextStyle(fontSize: 20,color: Colors.white),),
                    InkWell(onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Termsandconditionpage()));
                    },child: Text("Terms of Service",style: TextStyle(fontSize: 20,color: Colors.white),)),
                  ],
                )
              ],
            ),
          ),
        ),
        
        
        
        Container(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Center(child: Text("2024 TimelessGem. All rights reserved.",style: TextStyle(fontSize: 25,),)),
          ),
        )
      ],
    );
  }}