import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class GetStarted extends StatefulWidget {
  const GetStarted({super.key});

  @override
  State<GetStarted> createState() => _GetStartedState();
}

class _GetStartedState extends State<GetStarted> {
  bool _isClicked = false;
  bool _ishover = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          MouseRegion(
            onEnter: (_) => setState(()=> _ishover = true),
            onExit: (_) => setState(() => _ishover = false),
            child: GestureDetector(
              onTap: (){
                setState(() {
                _isClicked = !_isClicked;
                });
              },
              child: TweenAnimationBuilder<double>(
                duration: Duration(milliseconds: 300),
                tween: Tween(begin: 0.0, end: _ishover ? 1.0 : 0.0),
                builder: (context, hoverAmount, child){
                  Color textColor = Color.lerp(Colors.black, Colors.blueAccent, hoverAmount)!;
                  List<Shadow>? textShadow = hoverAmount > 0
                  ? [
                    Shadow(
                      offset: Offset(2, 2),
                      blurRadius: 8,
                      color: Colors.blue.withOpacity(hoverAmount * 0.5)
                    )
                  ] : null;  
                return Text("Welcome to My Simple App",
                style: GoogleFonts.poppins(
                fontSize: 30,
                fontWeight: FontWeight.w600,
                color: textColor,
                shadows: textShadow
                            ),
                            );
                }
              ),
            ),
          ),

        SizedBox(height: 30,),

          AnimatedOpacity(
            opacity: _isClicked ? 1.0 : 0.0,
            duration: Duration(milliseconds: 300),
            child: ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/loginpage');
            }, 
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.cyan,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              textStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5), // Rounded corners
                    ),
            elevation: 5,                          // Shadow depth
            minimumSize: Size(200, 60),  
            ),
            child: Text("Get Started",
            style: TextStyle(
              color: Colors.white,
            ),),),
          )
        ],),
      ),
    );
  }
}