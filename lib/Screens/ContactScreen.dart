import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:timelessgem/Pages/TermsandConditionPage.dart';
class Contactscreen extends StatelessWidget{
  const Contactscreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF2F2F2),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            children: [
              Box1(),
              Box2(),
              ContactForm()
            ],
          ),
        ),
      ),
    );
  }
}

class Box1 extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: RichText(
          text: TextSpan(
            style: const TextStyle(
              color: Colors.black,
              fontSize: 20,
              height: 1.5
            ),
            children: [
              const TextSpan(
                text:
                "To return or replace the product, please contact us on the given number or email. Before returning or replacing the product, please read the ",
              ),
              TextSpan(
                text: "terms and conditions",
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
                // link action
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Termsandconditionpage()));
                  },
              ),
              const TextSpan(
                text: " properly.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class Box2 extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Container(
      color: Colors.white,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Contact Details",style: TextStyle(fontSize: 24,fontWeight: FontWeight.w700),),
            RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 20,color: Colors.black,height: 1.5),
                  children:[
                    TextSpan(
                      text: "Email :"
                    ),
                    TextSpan(
                      text: "support@timelessgem.com",
                      style: TextStyle(color: Colors.blueAccent)
                    ),
                    TextSpan(
                      text: "\nPhone : +91-800-123-4567 +91-800-234-9876",
                    ),
                    TextSpan(
                      text: "\nContact us on - Monday to Friday: 9 AM – 6 PM EST",
                    )
                  ]
                )
            ),
          ],
        ),
      ),
    );
  }
}
class ContactForm extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 5,
          children: [
            Text("Contact Form",style: TextStyle(fontSize: 24,fontWeight: FontWeight.w700),),
            Text("Have a question or need assistance? Fill out the form below and our team will get back to you promptly",style: TextStyle(fontSize: 20,height: 1.5),),
            TextField(
              decoration: InputDecoration(
                labelText: "Name",
                hintText: "John Doe",
                border: OutlineInputBorder()
              ),
            ),
            TextField(
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "johndoe@gmail.com",
                border: OutlineInputBorder()
              ),
            ),
            TextField(
              decoration: InputDecoration(
                labelText: "Subject",
                hintText: "Subject",
                border: OutlineInputBorder()
              ),
            ),
            TextField(
              minLines: 4,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: "Message",
                hintText: "Type here",
                border: OutlineInputBorder()
              ),
            ),
            FilledButton(
                onPressed: (){},
                style: FilledButton.styleFrom(
                  backgroundColor: Color(0xFFF2F2F2),
                  padding: const EdgeInsets.symmetric(horizontal: 80,vertical: 10),
                  shape: LinearBorder()
                ),
                  child: Text("Send",style: TextStyle(color: Colors.black),),
            )
          ],
        ),
      ),
    );
  }
}