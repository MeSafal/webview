import 'package:flutter/material.dart';
import 'package:webview/screen/mainscreen.dart';

bool tryConnection = false;

class noConnect extends StatefulWidget {
  const noConnect({super.key});

  @override
  State<noConnect> createState() => _noConnectState();
}

class _noConnectState extends State<noConnect> {
  showConnectedStatus() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Back Connection",
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          child: Center(
            child: Column(
              children: [
                SizedBox(
                  height: 300,
                ),
                Center(
                  child: Text(
                    "Oops! No internet connection ",
                  ),
                ),
                TextButton(
                  onPressed: () {
                    tryConnection = true;
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => webView(),
                      ),
                    );
                  },
                  child: Center(
                    child: Text(
                      "Try again !",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
