/*
    날짜 : 2025/10/29
    이름 : 정순권
    내용 : Flutter JSON 처리 실습
 */

import 'dart:convert';

import 'package:flutter/material.dart';

class Todo {
  int id;
  String title;
  bool complete;

  // 기본 생성자, 이름이 있는 매개 변수
  Todo({required this.id, required this.title, required this.complete});

  // factory 생성자, Json -> Todo 객체
  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      complete: json['complete'],
    );
  }

  // Todo 객체 -> JSON 객체
  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'complete': complete};
  }
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('03.Flutter JSON 처리 실습')),
        body: JsonScreen(),
      ),
    );
  }
}

class JsonScreen extends StatefulWidget {
  const JsonScreen({super.key});

  @override
  State<StatefulWidget> createState() => _JsonScreenState();
}

class _JsonScreenState extends State<JsonScreen> {
  // JSON 문자열
  final String jsonString = '''
  {
    "id" : 1,
    "title" : "Flutter JSON 실습",
    "complete" : false
  }
  ''';

  Map<String, dynamic>? jsonData;
  Todo? todo;
  String? encodedJson;

  // Json 문자열 -> Todo 객체 변환(Decoding)
  void decodingTodo() {
    setState(() {
      Map<String, dynamic> todoMap = jsonDecode(jsonString);
      todo = Todo.fromJson(todoMap);
    });
  }

  // Todo 객체 -> JSON 문자열 변환(Encoding)
  void encodingTodo() {
    if (todo != null) {
      setState(() {
        encodedJson = jsonEncode(todo!.toJson());
      });
    }
  }

  // Json 문자열 -> Map 객체 변환(Parsing)
  void parsingTodo() {
    setState(() {
      jsonData = jsonDecode(jsonString);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Text('Todo : ${jsonData.toString()}'),
          ElevatedButton(
            onPressed: parsingTodo,
            child: const Text('JSON Parsing'),
          ),
          const SizedBox(height: 20),

          Text('Todo : ${todo.toString()}'),
          ElevatedButton(
            onPressed: decodingTodo,
            child: const Text('JSON Decode'),
          ),
          const SizedBox(height: 20),

          Text('User : $encodedJson'),
          ElevatedButton(
            onPressed: encodingTodo,
            child: const Text('JSON Encode'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
