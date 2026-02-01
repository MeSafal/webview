import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:webview/place.dart';
import 'package:webview/screen/mainscreen.dart';

class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {
  var time = DateTime.now();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    navigateToHome();
  }

  navigateToHome() async {
    await Future.delayed(
      Duration(
        seconds: 5,
      ),
      () {},
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => time.month == 7 ? webView() : placehold(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Row(
                  children: [
                    SizedBox(
                      width: 100,
                    ),
                    Container(
                      height: 200,
                      child: Image.asset(
                        'assets/images.gif',
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "Nepalese Scholar ",
                style: TextStyle(
                  color: Colors.pink,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // SizedBox(
              //   height: 200,
              // ),
              Text(
                " Developed with ❤ by Gokul Subedi",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
