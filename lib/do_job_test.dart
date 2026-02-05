import 'package:flutter/material.dart';
import 'package:flutter_application_1/commentaries.dart';

void main() {
  runApp(DoJobTest());
}

class DoJobTest extends StatefulWidget {
  const DoJobTest({super.key});

  @override
  State<DoJobTest> createState() => _DoJobTestState();
}

Map article = {
  
};

class _DoJobTestState extends State<DoJobTest> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    
    // Для маленьких экранов используем адаптивные значения
    bool isSmallScreen = screenWidth < 350;
    return MaterialApp(
      home: Scaffold(
      backgroundColor: Color.fromARGB(255, 241, 194, 28),
      body: Container(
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
                    // Заголовок и текст вопроса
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
                    
                    // Категория и статус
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
                        SizedBox(width: 16.0,),
                        Chip(
                          label: Text(
                            article['status'] == 'open' ? 'Открыт' : 'Закрыт',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 11 : 12,
                              color: article['status'] == 'open'
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          backgroundColor: Colors.white.withOpacity(0.9),
                        ),
                        IconButton(onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => CommentsApp()));
                        }, icon: Icon(Icons.question_answer, size: 25.0,color: Colors.white,))
                      ],
                    ),
                    
                    SizedBox(height: isSmallScreen ? 12 : 16),
                    
                    // Кнопка ответить
                    Center(
                      child: GestureDetector(
                        onTap: () {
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
                                      // Поле для ответа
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
                                      
                                      // Кнопка отправить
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
                                          onPressed: () {
                                            // Действие при отправке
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
            )
    ),
    );
  }
}