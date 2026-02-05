import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';


class Question {
  final String id;
  final String text;
  
  Question({required this.id, required this.text});
  
  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      text: json['text'],
    );
  }
}

class DatabaseService {
  static final DatabaseService instance = DatabaseService._constructor();
  Database? _db;
  bool _isInitialized = false;
  
  DatabaseService._constructor() {
    _initializeDatabase();
  }

  Future<void> _initializeDatabase() async {
    if (!_isInitialized) {
      try {
        databaseFactory = databaseFactoryFfiWeb;
        _isInitialized = true;
        print('Database factory initialized for Web');
      } catch (e) {
        print('Database factory initialization failed: $e');
      }
    }
  }

  Future<Database> get database async {
    if (_db != null) return _db!;
    await _initializeDatabase();
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    try {
      const dbName = 'study_community.db';
      print('Opening database: $dbName');
      
      return await databaseFactory.openDatabase(
        dbName,
        options: OpenDatabaseOptions(
          version: 1,
          onCreate: (db, version) async {
            print('Creating tables...');
            await db.execute('''
              CREATE TABLE IF NOT EXISTS questions (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                user_id INTEGER,
                category TEXT,
                title TEXT,
                text TEXT,
                status TEXT DEFAULT 'open',
                created_at TEXT DEFAULT (datetime('now'))
              )
            ''');
             await db.execute('''
            CREATE TABLE IF NOT EXISTS answers (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              question_id INTEGER,
              user_id INTEGER,
              text TEXT,
              likes INTEGER DEFAULT 0,
              is_solution BOOLEAN DEFAULT FALSE,
              created_at TEXT DEFAULT (datetime('now'))
            )
          ''');
            print('Tables created successfully');
          },
        ),
      );
    } catch (e) {
      print('Error initializing database: $e');
      rethrow;
    }
  }

  // Сохранение вопроса в БД
  Future<int> addQuestion(int user_id, String username, int a_id, String category,String title, String text, String status) async {
    try {
      final db = await database;
      final Uuid uuid = Uuid();
      final Map<String, dynamic> questionData = {
        "user_id": user_id,
        "username": username,
        "id": a_id,
        "category": category,
        "title": title,
        "text": text,
        "status": status,
        'created_at': DateTime.now().toIso8601String(),
      };
      
      final id = await db.insert('questions', questionData);
      print('Question added with ID: $id');
      return id;
    } catch (e) {
      print('Error adding question: $e');
      return -1;
    }
  }

Future<List<Map<String, dynamic>>> getAnswersByQuestionId({
  required int questionId,
  String orderBy = 'created_at ASC', // или 'likes DESC' для сортировки по лайкам
  int limit = 100,
  int offset = 0,
}) async {
  try {
    print('📋 Getting answers for question ID: $questionId');
    
    final db = await database;
    
    
    // Получаем ответы с сортировкой и пагинацией
    final result = await db.query(
      'answers',
      where: 'question_id = ?',
      whereArgs: [questionId],
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
    
    print('✅ Found ${result.length} answers for question $questionId');
    return result;
  } catch (e) {
    print('❌ Error getting answers for question $questionId: $e');
    print('Stack trace: ${e.toString()}');
    return [];
  }
}

  
Future<int> addAnswer({
  required int questionId,
  required String text,
}) async {
  try {
    final db = await database;
    
    return await db.transaction((txn) async {
      // 1. Создаем данные ответа
      final Map<String, dynamic> answerData = {
        'question_id': questionId,
        'text': text,
        'likes': 0, // DEFAULT 0
        'is_solution': 0, // FALSE в SQLite это 0
        'created_at': DateTime.now().toIso8601String(),
      };
      
      print('Inserting answer data: $answerData');
      print('Id: $questionId');
      
      // 2. Вставляем ответ в БД
      // AUTOINCREMENT сгенерирует id автоматически
      final answerId = await txn.insert('answers', answerData);
      
      print('✅ Answer added with ID: $answerId');
      
      // 3. Возвращаем сгенерированный ID
      return answerId;
    });
  } catch (e) {
    print('Error adding answer: $e');
    return -1;
  }
}
// Получение вопроса по ID
/*   Future<Map<String, dynamic>?> getQuestionById(int id) async {
    try {
      final db = await database;
      final result = await db.query(
        'questions',
        where: 'id = ?',
        whereArgs: [id],
      );
      return result.isNotEmpty ? result.first : null;
    } catch (e) {
      print('Error getting question by ID: $e');
      return null;
    }
  }
 */
  // Обновление вопроса
/*   Future<bool> updateQuestion(int id, String title, String text, String category) async {
    try {
      final db = await database;
      final updatedRows = await db.update(
        'questions',
        {
          'title': title,
          'text': text,
          'category': category,
        },
        where: 'id = ?',
        whereArgs: [id],
      );
      return updatedRows > 0;
    } catch (e) {
      print('Error updating question: $e');
      return false;
    }
  } */

  // Удаление вопроса
/*   Future<bool> deleteQuestion(int id) async {
    try {
      final db = await database;
      final deletedRows = await db.delete(
        'questions',
        where: 'id = ?',
        whereArgs: [id],
      );
      return deletedRows > 0;
    } catch (e) {
      print('Error deleting question: $e');
      return false;
    }
  } */

  // Поиск вопросов по категории
/*   Future<List<Map<String, dynamic>>> getQuestionsByCategory(String category) async {
    try {
      final db = await database;
      final result = await db.query(
        'questions',
        where: 'category = ?',
        whereArgs: [category],
        orderBy: 'created_at DESC',
      );
      return result;
    } catch (e) {
      print('Error getting questions by category: $e');
      return [];
    }
  } */

 /*  static Future<bool> createQuestion(String title, String text, String category) async {
  try {
    final response = await http.put(
      Uri.parse('http://localhost:5000/api/questions'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer',
      },
      body: json.encode({
        'title': title,
        'text': text,
        'category': category,
      }),
    );
    
    return response.statusCode == 201;
  } catch (e) {
    print('Error: $e');
    return false;
  }
} */

  /* static Future<List<Map<String, dynamic>>> getQuestions2() async {
  try {
    final response = await http.get(
      Uri.parse('http://localhost:5000/api/questions'),
    );
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      // Просто возвращаем список Map без преобразования в Question
      return (data['questions'] as List).cast<Map<String, dynamic>>();
    }
    return [];
  } catch (e) {
    print('Error: $e');
    return [];
  }
}
 */
}