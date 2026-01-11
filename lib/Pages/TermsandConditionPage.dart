import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:timelessgem/Widgets/TopAppBar.dart';

final List<Map<String, String>> termsAndConditions = [
  {
    "title": "Acceptance of Terms",
    "content":
    "By using our website, you acknowledge that you have read, understood, and agree to be bound by these Terms. These Terms constitute a legally binding agreement between you and TimelessGem."
  },
  {
    "title": "Changes to Terms",
    "content":
    "We reserve the right to update or modify these Terms at any time without prior notice. Your continued use of the website following any changes constitutes your acceptance of the new Terms."
  },
  {
    "title": "Use of the Website",
    "content":
    "You agree to use our website only for lawful purposes and not infringe the rights of others or disrupt normal website use."
  },
  {
    "title": "Account Registration",
    "content":
    "You may be required to create an account. You are responsible for maintaining the confidentiality of your account information."
  },
  {
    "title": "Privacy Policy",
    "content":
    "Your use of our website is governed by our Privacy Policy, which explains how we collect and use your personal information."
  },
  {
    "title": "Product Information",
    "content":
    "We strive to provide accurate product information but do not guarantee error-free content."
  },
  {
    "title": "Pricing and Availability",
    "content":
    "Prices and availability are subject to change without notice."
  },
  {
    "title": "Payment",
    "content":
    "You agree to pay all charges incurred using your payment method."
  },
  {
    "title": "Shipping and Returns",
    "content":
    "Shipping and return policies apply to all orders."
  },
  {
    "title": "Intellectual Property",
    "content":
    "All website content is the property of TimelessGem and protected by law."
  },
  {
    "title": "Disclaimer of Warranties",
    "content":
    "Products and services are provided \"as is\" without warranties."
  },
  {
    "title": "Indemnification",
    "content":
    "You agree to indemnify TimelessGem from claims arising from website use."
  },
  {
    "title": "Governing Law",
    "content":
    "These Terms are governed by applicable local laws."
  },
  {
    "title": "Contact Information",
    "content":
    "Email: support@timelessgem.com\nPhone: 1-800-123-4567\nAddress: Raipur, Chhattisgarh, India"
  },
];

class Termsandconditionpage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.black,
        title: Topappbar(),
      ),

      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 15,
              children: [
                Text("Terms and Conditions",style: TextStyle(fontSize: 28,fontWeight: FontWeight.w700),),
                Text("**Effective Date: July 27, 2024**",style: TextStyle(fontSize: 23),),
                Text(style: TextStyle(fontSize: 20,height: 1.2),'Welcome to TimelessGem. These Terms and Conditions ("Terms") govern your use of our website, products, and services. By accessing or using our website, you agree to comply with and be bound by these Terms. If you do not agree with these Terms, please do not use our website.'),
                ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext content,int index){
                  final item = termsAndConditions[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(
                  "${index + 1}. ${item['title']}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                      const SizedBox(height: 3),
                    Text(
                      item['content']!,
                      style: const TextStyle(fontSize: 16, height: 1.5),
                    ),
                      const SizedBox(height: 8,)
                    ],
                  );
                },itemCount: termsAndConditions.length,)
              ],
            ),
          ),
        ),
      ),
    );
  }

}