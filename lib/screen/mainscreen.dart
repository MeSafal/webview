import 'dart:async';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:webview/network/noconnect.dart';

import 'package:connectivity_plus/connectivity_plus.dart' as connect;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

bool coneectionStatus = false;
bool firstConnect = true;

class webView extends StatefulWidget {
  const webView({super.key});

  @override
  State<webView> createState() => _webViewState();
}

bool myValue = true;

class _webViewState extends State<webView> {
  double _progress = 0;
  int i = 0;
  late InAppWebViewController inAppWebViewController;
  late StreamSubscription subscription;
  bool isconnected = false;
  bool isAlert = false;
  bool tries = false;

  // This widget is the root of your application.
  @override
  @override
  void initState() {
    super.initState();
    getConnectivity();
  }

  getConnectivity() {
    try {
      subscription = connect.Connectivity()
          .onConnectivityChanged
          .listen((connect.ConnectivityResult result) async {
        isconnected = await InternetConnectionChecker().hasConnection;
        if (isAlert == false && isconnected == false) {
          coneectionStatus = isconnected;
          showDialogBox(context);
          setState(
            () {
              isAlert = true;
            },
          );
        }
      });
    } catch (error) {}
    if (myValue) {
      regularCheck();
    }
  }

  showConnected() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Back Connection",
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  regularCheck() async {
    isconnected = await InternetConnectionChecker().hasConnection;
    if (isAlert == false && isconnected == false) {
      isAlert = true;
      showDialogBox(context);
      setState(() {});
    }
    if (isconnected && tryConnection) {
      tryConnection = false;
      showConnected();
    } else if (isconnected == false && tryConnection) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => noConnect(),
        ),
      );
    }
    if (isconnected == false && firstConnect) {
      firstConnect = false;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => noConnect(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        var islastPage = await inAppWebViewController.canGoBack();
        if (islastPage) {
          inAppWebViewController.goBack();
          return false;
        }
        return true;
      },
      child: SafeArea(
        child: Scaffold(
          body: Stack(
            children: [
              InAppWebView(
                initialUrlRequest: URLRequest(
                  url: Uri.parse(
                    "https://www.sahdhiraj.com.np/?m=1",
                  ),
                ),
                onWebViewCreated: (InAppWebViewController controller) {
                  inAppWebViewController = controller;
                },
                onProgressChanged:
                    (InAppWebViewController controller, int progress) {
                  setState(
                    () {
                      _progress = progress / 100;
                    },
                  );
                },
              ),
              _progress < 1
                  ? Container(
                      child: LinearProgressIndicator(
                        value: _progress,
                      ),
                    )
                  : SizedBox(
                      height: 0,
                    ),
            ],
          ),
        ),
      ),
    );
  }

  showDialogBox(context) {
    showCupertinoDialog<String>(
      context: context,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: Text(
          "No Connection!",
          style: TextStyle(fontSize: 20),
        ),
        content: Text("Please make sure you are conneted to Internet"),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              setState(() {
                isAlert = false;
                myValue = false;
              });
              Navigator.pop(context);
            },
            child: Text(
              "Ok",
              style: TextStyle(
                color: Colors.green,
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context, "Cancel");
              setState(() {
                myValue = false;
              });
              isconnected = await InternetConnectionChecker().hasConnection;
              tryConnection = false;
              setState(() {
                myValue = true;
              });
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return isconnected ? webView() : noConnect();
                  },
                ),
              );
            },
            child: Text(
              "Retry",
              style: TextStyle(
                color: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
