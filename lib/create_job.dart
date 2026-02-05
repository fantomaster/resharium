import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/database.service.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';



class CreateJob extends StatefulWidget {
  const CreateJob({super.key});

  @override
  State<CreateJob> createState() => _CreateJobState();
}

class _CreateJobState extends State<CreateJob> {
  final TextEditingController textEditingController1 = TextEditingController();
  final TextEditingController textEditingController2 = TextEditingController();
  String lesson = "";
  int step = 1;
  bool isError = false;
 @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 241, 194, 28),
      appBar: AppBar(
        title: const Text('Написать задачу'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body:  Center(
        child: Container(
          width: screenWidth * 0.8,
          margin: EdgeInsets.only(top: 30.0),
          child: Center(
            child: Form(child: Column(
              children: [
                Container(
                  
                  decoration: BoxDecoration(
                    color: Colors.white,
                    
                    borderRadius: BorderRadius.circular(15.0)
                  ),
                  margin: EdgeInsets.only(bottom: 30.0),
                  child: TextFormField( 
                    controller: step == 1 ? textEditingController1 : textEditingController2,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                         borderRadius: BorderRadius.circular(15.0),
                      ),
                      contentPadding: EdgeInsets.all(40.0),
                      hintText: step == 1 ? "Краткое описание задачи" : "Условие задачи"
                    ),
                  ),
                ),
                GestureDetector(
                  child: Container(
                    height: 50.0,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15.0)
                    ),
                    child: Center(
                      child: Column(
                        children: [Text(
                        "Шаг $step из 2",
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.w600
                        ),
                      ),
                      Text(
                        "Нажмите для следующего шага",
                        style: TextStyle(fontSize: 10.0),
                        textAlign: TextAlign.center,
                      )
                      ],
                      )
                    ),
                  ),
                  onTap: () {
                    if (step == 2) {
                      setState(() {
                        step = 1;
                      });
                    } else {
                      setState(() {
                        step = 2;
                      });
                    }
                  }
                ),
                Container(
  margin: EdgeInsets.only(top: 20.0),
  child: ToggleButtons(
    isSelected: [
      lesson == "Физика",
      lesson == "Алгебра",
    ],
    onPressed: (int index) {
      setState(() {
        lesson = index == 0 ? "Физика" : "Алгебра";
      });
    },
    children: [
      Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Text("Физика"),
      ),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Text("Алгебра"),
      ),
    ],
    borderRadius: BorderRadius.circular(10),
    selectedBorderColor: Color(0xFF580EAD),
    borderColor: Color(0xFF580EAD),
    selectedColor: Colors.white,
    fillColor: Color(0xFF580EAD),
    color: Color(0xFF580EAD),
  ),
),
                GestureDetector(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color.fromARGB(180, 255, 255, 255),
                      borderRadius: BorderRadius.circular(30.0)
                    ),
                    margin: EdgeInsets.only(top: 20.0),
                    width: 150.0,
                    height: 50.0,
                    child: Center(
                      child: Text(
                      isError ? 'Поля пустые':'Создать',
                      style: TextStyle(
                        color: isError ? Colors.red : Color(0xFF580EAD),
                        fontWeight: FontWeight.w600,
                        fontSize: 15.0
                      ),
                    ),
                    )
                  ),
                 onTap: () async {
  if (textEditingController1.text.isNotEmpty && textEditingController2.text.isNotEmpty && lesson.isNotEmpty) {
    final docRef = FirebaseFirestore.instance.collection('questions').doc();
    
    await docRef.set({
      'id': docRef.id,
      'title': textEditingController1.text,
      'text': textEditingController2.text,
      'status': '', // Пустое поле
      'created_at': '', // Пустое поле
      'user_id': '', // Пустое поле
      'category': lesson,
    });

    await Future.delayed(Duration(milliseconds: 100));
    setState(() {});
    Navigator.pop(context);
  } else {
    isError = true;
    setState(() {});
  }
},
                )
              ],
            )),
          ),
        ),
      ),
    );
  }
  }
