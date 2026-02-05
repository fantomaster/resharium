import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/do_job2.dart';
import 'package:flutter_application_1/services/database.service.dart';
import 'create_job.dart';
import 'do_job.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:io';
import 'dart:typed_data'; 
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async{
    await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  WidgetsFlutterBinding.ensureInitialized(); 
  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      theme: ThemeData.light(),
      home: /* const  */ MyHomePage(), // Вынес главную страницу в отдельный виджет
    );
  }
}

class MyHomePage extends StatelessWidget {
/*   const MyHomePage({super.key}); */

  final DatabaseService _databaseService = DatabaseService.instance;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 241, 194, 28),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(10.0),
              margin: EdgeInsets.only(left: 5.0,right: 5.0),
              decoration: BoxDecoration(
                
                borderRadius: BorderRadius.circular(20.0)
              ),
              child: const Text(
                textAlign: TextAlign.center,
              "Добро пожаловать в Решариум",
              style: TextStyle(fontSize: 25.0,fontWeight: FontWeight.w600),
            ),
            ),
            const SizedBox(height: 50.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const CreateJob())
                  ),
                  child: Container(
                    width: screenWidth * 0.45,
                    height: screenHeight * 0.5,
                    child: const Center(child: Text("Создать вопрос",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600),)),
                    
                    decoration: BoxDecoration(
                      color: Color(0xFF580EAD),
                      borderRadius: BorderRadius.circular(40.0)
                    ),
                  ),
                ),
                SizedBox(width: screenWidth * 0.05,),
                GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => QCard())
                  ),
                  child: Container(
                    width: screenWidth * 0.45,
                    height: screenHeight * 0.5,
                    child: const Center(child: Text("Решать задачи",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600),)),
                    
                    decoration: BoxDecoration(
                      color: Color(0xFF580EAD),
                      borderRadius: BorderRadius.circular(40.0)
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



/* class DoJob extends StatelessWidget {
  const DoJob({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Убрал MaterialApp, используем Scaffold
      appBar: AppBar(
        title: const Text('Do Job'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: const Center(
        child: Text('Do Job Page'),
      ),
    );
  }
} */