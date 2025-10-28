/*
    날짜 : 2025/10/28
    이름 : 정순권
    내용 : 6장 Navigation Route 실습
 */

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // 앱이 처음 시작할 때 보여 지는 화면 경로
      initialRoute: '/first',
      
      // 전체 화면 경로 설정 및 위젯 맵핑
      routes: {
        '/first': (context) => const FirstScreen(),
        '/second': (context) => const SecondScreen(),
        '/third': (context) => const ThirdScreen(),
      },
    );
  }
}

class FirstScreen extends StatelessWidget{
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('02.내비게이션 Route 실습'),),
      body: Column(
        children: [
          const Text('First Screen', style: TextStyle(fontSize: 36),),
          const SizedBox(height: 10,),
          ElevatedButton(
              onPressed: (){
                Navigator.pushNamed(context, '/second');
              },
              child: const Text('Second Screen 이동')
          ),
        ],
      )
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('02.내비게이션 Route 실습'),),
        body: Column(
          children: [
            const Text('Second Screen', style: TextStyle(fontSize: 36),),
            const SizedBox(height: 10,),
            ElevatedButton(
                onPressed: (){
                  Navigator.pushNamed(context, '/first');
                },
                child: const Text('First Screen 이동')
            ),
            ElevatedButton(
              onPressed: (){
                Navigator.pushNamed(context, '/third');
              },
              child: const Text('Third Screen 이동')
            ),
          ],
        )
    );
  }
}

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('02.내비게이션 Route 실습'),),
        body: Column(
          children: [
            const Text('Third Screen', style: TextStyle(fontSize: 36),),
            const SizedBox(height: 10,),
            ElevatedButton(
                onPressed: (){
                  Navigator.pushNamed(context, '/second');
                },
                child: const Text('Second Screen 이동')
            ),
          ],
        )
    );
  }
}