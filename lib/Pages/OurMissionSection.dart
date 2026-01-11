import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class Ourmissionsection extends StatefulWidget{
  Ourmissionsection({super.key});
  @override
  State<Ourmissionsection> createState() => _OurmissionsectionState();
}

class _OurmissionsectionState extends State<Ourmissionsection> {
  late VideoPlayerController videoController;
  @override
  void initState() {
    super.initState();
    videoController = VideoPlayerController.asset("assets/Videos/cgi.mp4")..initialize().then((_){
      videoController.play();
      videoController.setLooping(true);
      setState(() {

      });
    });
    videoController.setVolume(0.0);
  }
  @override
  void dispose() {
    super.dispose();
    videoController.dispose();
  }
  @override
  Widget build(BuildContext context){
    return Container(
      child: Stack(
        children: [
          SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.fitHeight,
              child: SizedBox(
                height: videoController.value.size.height,
                width: videoController.value.size.width,
                child: VideoPlayer(videoController),
              ),
            ),
          ),
          Positioned(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Our Mission",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w500,color: Colors.white),),
                    SizedBox(height: 20,),
                    Text("Our mission is to provide exceptional timepieces that combine quality, style, and precision, ensuring every moment is captured in elegance",style: TextStyle(fontSize: 28,color: Colors.white),)
                  ],
                ),
              )
          )
        ],
      )
    );
  }
}