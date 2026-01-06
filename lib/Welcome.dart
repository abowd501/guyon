import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: InkWell(
        onTap: (){
        //  Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Login()));
        },
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: const BoxDecoration(
          image:DecorationImage(image: AssetImage("images/1.jpg"),fit: BoxFit.cover),
          ),
          child: SizedBox(height: 500,
          child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.white70
              ),
              child: Center(child: Text("Guyon",style: TextStyle(fontSize: 40,color: Colors.redAccent),))),
          ),
        ),
      ),
    );
  }
}
