import 'dart:math';

import 'package:flutter/material.dart';
import 'package:tcard/tcard.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

String generateName() {
  List<String> names = ["Александр", "Mikhail", "Екатерина", "Dmitry", "Анна", "Sergey", "Мария", "Ivan", "Ольга", "Andrey", "Наталья", "Alexey", "Татьяна", "Vladimir", "Елена", "Nikolay", "Ирина", "Pavel", "Светлана", "Konstantin"];
  final random = Random();
  int ind = random.nextInt(20);
  return names[ind];
}

void main() {
  runApp(
    MaterialApp(
      home: QCard()
    )
  );
}

Future<List<Map<String, dynamic>>> getAnswers(aid) async {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final search_articles = await _firestore
    .collection("answers")
    .where("question_id", isEqualTo: aid)
    .limit(50)
    .get();
  
  return search_articles.docs.map((doc) {
    return {
      'text': doc["text"],
    };
  }).toList();
}

Future<List<Map<String, dynamic>>> getQuestions() async {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final search_articles = await _firestore
    .collection("questions")
    .limit(50)
    .get();
  
  return search_articles.docs.map((doc) {
    final data = doc.data();
    
    return {
      'title': data['title'] ?? data['name'] ?? 'Без названия',
      'id': doc.id,
      'text': data["text"] ?? data["description"] ?? 'Нет описания',
      'category': data["category"] ?? data["lesson"] ?? 'Без категории'
    };
  }).toList();
}
class QCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    
    bool isSmallScreen = screenWidth < 350;
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Вопросы'),
      ),
      backgroundColor: Color.fromARGB(255, 241, 194, 28),
      body: FutureBuilder<List<Map<String,dynamic>>>(
        future: getQuestions(), 
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
            print(snapshot.error);
            return Center(child: Text('Ошибка: ${snapshot.error}'));
          }
          
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Вопросы не найдены'));
          }
          
          final articles = snapshot.data!;
          final cardWidgets = articles.map((article) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0),
                color: Color(0xFF580EAD),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              margin: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 8 : 16,
                vertical: 8,
              ),
              child: Padding(
                padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                article['title'] ?? 'Без названия',
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 16 : 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: isSmallScreen ? 8 : 12),
                              Text(
                                article['text'] ?? 'Нет описания',
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 13 : 14,
                                  color: Colors.black87,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    
                    SizedBox(height: isSmallScreen ? 12 : 16),
                    
                    Row(
                      children: [
                        Flexible(
                          child: Chip(
                            label: Text(
                              article['category'] ?? 'Без категории',
                              style: TextStyle(
                                fontSize: isSmallScreen ? 11 : 12,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            backgroundColor: Colors.white.withOpacity(0.9),
                          ),
                        ),
                        SizedBox(width: 16,),
                        Chip(label: GestureDetector(onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Scaffold(
                            appBar: AppBar(),
                            body: Center(
                              child: Card(
                                child: Container(
                                  width:screenWidth*0.8,
                                  child: FutureBuilder<List<Map<String, dynamic>>>(
                                    future: getAnswers(article['id']),
                                    builder: (context, snapshot) {
                                      if (snapshot.connectionState == ConnectionState.waiting) {
                                        return const Center(child: CircularProgressIndicator());
                                      }
                                      
                                      if (snapshot.hasError) {
                                        return Center(
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              const Icon(Icons.error, color: Colors.red, size: 48),
                                              const SizedBox(height: 16),
                                              Text('Ошибка: ${snapshot.error}'),
                                            ],
                                          ),
                                        );
                                      }
                                      
                                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                        return const Center(
                                          child: Text('Пока нет ответов'),
                                        );
                                      }
                                      
                                      final answers = snapshot.data!;
                                      
                                      return ListView.builder(
                                        itemCount: answers.length,
                                        itemBuilder: (context, index) {
                                          final answer = answers[index];
                                          return Column(
                                            children: [
                                              Text(generateName()),
                                              Text(answer["text"], textAlign: TextAlign.left,style: TextStyle(fontSize: 12.0),),
                                              Divider()
                                            ],
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          )));
                        }, child: Icon(Icons.question_answer, size: 10.0,)))
                      ],
                    ),
                    
                    SizedBox(height: isSmallScreen ? 12 : 16),
                    
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          TextEditingController textEditingControllerComment = TextEditingController();
                          Navigator.push(
                            context, 
                            MaterialPageRoute(
                              builder: (context) => Scaffold(
                                appBar: AppBar(
                                  title: Text('Ответить'),
                                ),
                                backgroundColor: Color.fromARGB(255, 241, 194, 28),
                                body: Padding(
                                  padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(20),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black12,
                                                blurRadius: 8,
                                                offset: Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: TextFormField(
                                            controller: textEditingControllerComment,
                                            minLines: 8,
                                            maxLines: 15,
                                            style: TextStyle(
                                              fontSize: isSmallScreen ? 14 : 16,
                                              color: Colors.black87,
                                            ),
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.all(16),
                                              hintText: "Введите ваш ответ здесь...",
                                              hintStyle: TextStyle(
                                                color: Colors.grey[600],
                                                fontSize: isSmallScreen ? 14 : 16,
                                              ),
                                              border: InputBorder.none,
                                            ),
                                          ),
                                        ),
                                      ),
                                      
                                      SizedBox(height: 16),
                                      
                                      Container(
                                        width: isSmallScreen ? 140 : 150,
                                        height: isSmallScreen ? 44 : 50,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(25),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black12,
                                              blurRadius: 6,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: TextButton(
                                          onPressed: () async {
                                            final docRef = FirebaseFirestore.instance.collection('answers').doc();
                                            await docRef.set({
                                              'question_id': article['id'],
                                              'user_id': '',
                                              'text': textEditingControllerComment.text,
                                              'likes': 0,
                                              'is_solution': false,
                                              'created_at': FieldValue.serverTimestamp(),
                                            });
                                            
                                            Navigator.pop(context);
                                          },
                                          style: TextButton.styleFrom(
                                            backgroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(25),
                                            ),
                                          ),
                                          child: Text(
                                            'Отправить',
                                            style: TextStyle(
                                              color: Color(0xFF580EAD),
                                              fontWeight: FontWeight.w600,
                                              fontSize: isSmallScreen ? 14 : 15,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: isSmallScreen ? 130 : 150,
                          height: isSmallScreen ? 36 : 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              'Ответить',
                              style: TextStyle(
                                color: Color(0xFF580EAD),
                                fontWeight: FontWeight.w600,
                                fontSize: isSmallScreen ? 13 : 15,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList();
          
          return TCard(
            cards: cardWidgets,
            size: Size(
              screenWidth - (isSmallScreen ? 16 : 32), 
              screenHeight * (isSmallScreen ? 0.85 : 0.8)
            ),
            onForward: (index, info) {},
          );
        }
      ),
    );
  }
}