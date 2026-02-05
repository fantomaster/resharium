import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/database.service.dart';
import 'package:tcard/tcard.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DoJob extends StatefulWidget {
  const DoJob({super.key});

  @override
  State<DoJob> createState() => _DoJobState();
}

Future<List<Map<String, dynamic>>> getQuestions() async {
      final FirebaseFirestore _firestore = FirebaseFirestore.instance;
final search_articles = await _firestore
    .collection("questions")
    .limit(50)
    .get();
      
  
  return search_articles.docs.map((doc) {
    return {
      'name': doc['name'],
      'id': doc['id'],
      'text': doc["text"]
    };
  }).toList();
}


class _DoJobState extends State<DoJob> {
  TCardController _controller = TCardController();
  
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 241, 194, 28),
      appBar: AppBar(
        title: const Text('Create Job'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: FutureBuilder<List<Map<String,dynamic>>>(
        future: getQuestions(), 
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
            return Center(child: Text('Ошибка: ${snapshot.error}'));
          }
          
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Статьи не найдены'));
          }
          
          final articles = snapshot.data!;
           
          final cardWidgets = articles.map((article) {
            return Container(
              
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0),
                color: Color(0xFF580EAD),
              ),
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 16), 
              height: screenHeight * 0.8,
              width: screenWidth * 0.95,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min, 
                  mainAxisAlignment: MainAxisAlignment.spaceAround,// Важно!
                  children: [
                    Card(
                      child: Container(
                        padding: EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            Text(
                              article['title'] ?? 'Без названия',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 18),
                            Text(
                              article['text'] ?? 'Нет описания',
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      )
                    ),
                    SizedBox(height: 16), // Уменьшил отступ
                    Row(
                      children: [
                        Chip(
                          label: Text(article['category'] ?? 'Без категории'),
                        ),
                        Spacer(),
                        Chip(
                          label: Text(
                            article['status'] == 'open' ? 'Открыт' : 'Закрыт',
                            style: TextStyle(
                              color: article['status'] == 'open'
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16), // Уменьшил отступ
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20.0)
                      ),
                      child: TextFormField( // Убрал Expanded и фиксированную высоту
                        maxLines: 3, // Ограничиваем количество строк
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          contentPadding: EdgeInsets.all(20.0),
                          hintText: "Ответ"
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
            size: Size(screenWidth * 0.92, screenHeight * 0.7),
            onForward: (index, info) {},
          );
        }
      )
    );
  }
}

/* Center(
        child: TCard(
          cards: cards,
          controller: _controller,
          size: Size(screenWidth, screenHeight),
        ),
      ) */