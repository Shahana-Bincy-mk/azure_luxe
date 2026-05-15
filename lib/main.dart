import 'package:azure_luxe/Forest.dart';
import 'package:azure_luxe/apage.dart';

import 'package:azure_luxe/bn.dart';
import 'package:azure_luxe/global_or_sate.dart';
import 'package:azure_luxe/home.dart';
import 'package:azure_luxe/azuresplash.dart';

import 'package:flutter/material.dart';
import 'dart:io';
import 'global_or_sate.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadData();
  await Firebase.initializeApp(
     options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Azure Luxe",
      home:AzureSplash(),debugShowCheckedModeBanner: false,
    );
  }
}

