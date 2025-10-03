import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

class MyFirstGame extends FlameGame {
  // onLoad 함수: 게임이 화면에 로드될 때 딱 한 번 호출되는 특별한 함수입니다.
  // 캐릭터 생성, 배경음악 재생 등 초기 준비 작업을 여기서 합니다.
  @override
  Future<void> onLoad() async {
    // 1. CircleComponent 라는 '원형 소품'을 만듭니다.
    final player = CircleComponent(
      radius: 30, // 반지름은 30
      paint: Paint()..color = Colors.blue, // 파란색으로 칠하고
      position: Vector2(100, 100), // 무대 왼쪽 위에서 (100, 100) 위치에 놓습니다.
    );
    
    // 2. add() 주문으로 '원형 소품'을 무대(게임 세상)에 올립니다!
    add(player);
  }
}

// main 함수는 이전과 동일합니다.
void main() {
  final game = MyFirstGame();
  runApp(GameWidget(game: game));
}