import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final GoogleSignIn gSignIn = GoogleSignIn.instance;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await gSignIn.initialize(
        serverClientId:
            "YOUR_SERVER_CLIENT_ID.apps.googleusercontent.com",
      );
    });
  }

  final scopes = <String>["https://www.googleapis.com/auth/contacts.readonly"];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              //authenticate (signin)
              final gUser = await gSignIn.authenticate();

              //authorisation (for accessToken)
              final gAuth = await gUser.authorizationClient.authorizeScopes(
                scopes,
              );
              String accessToken = gAuth.accessToken;

              log("AccessToken: $accessToken");
            },
            child: Text("GAuth"),
          ),
        ),
      ),
    );
  }
}