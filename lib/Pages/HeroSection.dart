import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:timelessgem/Providers/MenuIndexProvider.dart';
import 'package:video_player/video_player.dart';
import 'package:provider/provider.dart';


class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => HeroSectionState();
}

class HeroSectionState extends State<HeroSection> {
  late VideoPlayerController videoController;

  @override
  void initState() {
    super.initState();
    videoController = VideoPlayerController.asset("assets/Videos/video4.mp4")
      ..initialize().then((_) {
        videoController.play();
        videoController.setLooping(true);
        setState(() {});
      }).catchError((error) {
        print("Video error: $error");
      });
  }

  @override
  void dispose() {
    videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
          children: [
            SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.fitHeight,
                child: SizedBox(
                  width: videoController.value.size.width ?? 1,
                  height: videoController.value.size.height ?? 1,
                  child: VideoPlayer(videoController),
                ),
              ),
            ),
            Positioned(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(style: TextStyle(fontSize: 33,height: 1.3,color: Colors.white,fontWeight: FontWeight.w600),"Discover Timeless Elegance with Our Exquisite Watch Collection"),
                      Text(style: TextStyle(fontSize: 23,color: Colors.white70),"Explore a curated selection of luxury and modern timepieces that redefine style."),
                      FilledButton(
                        style: FilledButton.styleFrom(
                            backgroundColor: Colors.black26,
                            minimumSize: Size(40, 25)
                        ),
                        onPressed: (){
                          Provider.of<Menuindexprovider>(context,listen: false).setIndex(1);
                        },
                        child: Text("Shop now",style: TextStyle(fontSize: 18),),
                      )
                    ],
                  ),
                )
            )
          ]
      ),
    );
  }
}