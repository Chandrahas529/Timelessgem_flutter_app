import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class Aboutscreen extends StatefulWidget{
  const Aboutscreen({super.key});

  @override
  State<Aboutscreen> createState() => _AboutscreenState();
}

class _AboutscreenState extends State<Aboutscreen> {
  var activeBox = 1;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Column(
          children: [
            Expanded(
              flex: activeBox==1 ? 3 : 1,
              child: GestureDetector(
                child: AnimatedContainer(
                  duration: Duration(seconds: 1),
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/Images/repair3.png"),fit: BoxFit.cover)
                  ),
                  clipBehavior: Clip.hardEdge,
                  width: double.infinity,
                  child: SingleChildScrollView(
                    physics: activeBox == 1 ? const BouncingScrollPhysics() : const NeverScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(50.0),
                          child: Text("Brand Story",style: TextStyle(fontSize: 35,color: Colors.white),),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
                          child: Text(style: TextStyle(fontSize: 20,color: Colors.white),"At TimelessGem, we believe that a watch is more than just a timepiece; it’s a reflection of your personal style and a testament to timeless craftsmanship. Our passion for excellence drives us to curate a collection of watches that blend classic elegance with modern innovation."),
                        )
                      ],
                    ),
                  ),
                ),
                onTap: (){
                  setState(() {
                    activeBox = 1;
                  });
                },
              ),
            ),
            Divider(
              height: 5,
              thickness: 0,
            ),
            Expanded(
              flex: activeBox==2 ? 3 : 1,
              child: GestureDetector(
                child: AnimatedContainer(
                  duration: Duration(seconds: 1),
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/Images/repair8.png"),fit: BoxFit.cover)
                  ),
                  clipBehavior: Clip.hardEdge,
                  width: double.infinity,
                  child: SingleChildScrollView(
                    physics: activeBox == 2 ? const BouncingScrollPhysics() : const NeverScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(50.0),
                          child: Text("Mission",style: TextStyle(fontSize: 35,color: Colors.white),),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
                          child: Text(style: TextStyle(fontSize: 20,color: Colors.white),"Our mission is to provide exceptional timepieces that combine quality, style, and precision, ensuring every moment is captured in elegance."),
                        )
                      ],
                    ),
                  ),
                ),
                onTap: (){
                  setState(() {
                    activeBox = 2;
                  });
                },
              ),
            ),
            Divider(
              height: 5,
              thickness: 0,
            ),
            Expanded(
              flex: activeBox==3 ? 3 : 1,
              child: GestureDetector(
                child: AnimatedContainer(
                  duration: Duration(seconds: 1),
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/Images/repair9.png"),fit: BoxFit.cover)
                  ),
                  clipBehavior: Clip.hardEdge,
                  width: double.infinity,
                  child: SingleChildScrollView(
                    physics: activeBox == 3 ? const BouncingScrollPhysics() : const NeverScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(50.0),
                          child: Text("Why Choose Us",style: TextStyle(fontSize: 35,color: Colors.white),),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
                          child: Text(style: TextStyle(fontSize: 20,color: Colors.white),"With a commitment to superior quality, unparalleled customer service, and a dedication to craftsmanship, TimelessGem is your go-to destination for exquisite watches."),
                        )
                      ],
                    ),
                  ),
                ),
                onTap: (){
                  setState(() {
                    activeBox = 3;
                  });
                },
              ),
            ),
          ],
      ),
    );
  }
}