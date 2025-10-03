import 'package:flutter/material.dart';
import 'package:flame/game.dart';

// 1. 우리 게임의 총감독, 'FlameGame'을 상속받아 우리만의 게임 세상을 정의합니다.
// 클래스 이름을 'MyFirstGame'이라고 지었습니다.
class MyFirstGame extends FlameGame {
  // 지금은 비어있지만, 앞으로 이 클래스 안에서 모든 게임 이벤트가 발생하고,
  // 모든 게임 캐릭터들이 살아 숨 쉬게 될 겁니다.
}

void main() {
  // 2. 우리가 정의한 게임 세상(MyFirstGame)의 실제 인스턴스(복제품)를 만듭니다.
  final game = MyFirstGame();
  
  // 3. runApp으로 앱을 실행하되, 화면 전체를 GameWidget으로 채웁니다.
  // GameWidget은 Flame 게임을 Flutter 세상에 보여주는 창문 역할을 합니다.
  runApp(GameWidget(game: game));
}