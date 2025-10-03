import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flame/events.dart'; // 이벤트(탭, 드래그 등) 관련 능력을 사용하기 위해 필요
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // 키보드 입력을 위해 필요

// 1. TapCallbacks 능력을 컴포넌트에 추가(믹스인)합니다.
class Player extends CircleComponent with TapCallbacks {
  Player() : super(radius: 50, paint: Paint()..color = Colors.blue, anchor: Anchor.center);
  
  // 2. onTapDown 함수를 오버라이드(재정의)합니다.
  // 이 컴포넌트가 탭 되었을 때 Flame에 의해 자동으로 호출됩니다.
  @override
  void onTapDown(TapDownEvent event) {
    // 탭 이벤트가 발생하면, y 좌표를 30픽셀만큼 위로 이동시킵니다.
    position.y -= 30;
    
    print('플레이어가 탭 되었습니다!');
  }
  
  // 3. 키보드로 플레이어를 이동시키는 함수
  void moveWithKeyboard(LogicalKeyboardKey key) {
    const moveDistance = 20.0; // 한 번에 이동할 거리
    
    if (key == LogicalKeyboardKey.arrowUp) {
      position.y -= moveDistance;
      print('위쪽 화살표 키 눌림');
    } else if (key == LogicalKeyboardKey.arrowDown) {
      position.y += moveDistance;
      print('아래쪽 화살표 키 눌림');
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      position.x -= moveDistance;
      print('왼쪽 화살표 키 눌림');
    } else if (key == LogicalKeyboardKey.arrowRight) {
      position.x += moveDistance;
      print('오른쪽 화살표 키 눌림');
    }
  }
}

// 4. MyGame에 KeyboardEvents 믹스인 추가
class MyGame extends FlameGame with KeyboardEvents {
  late Player player;
  
  @override
  Future<void> onLoad() async {
    // 화면 중앙에 플레이어를 배치합니다.
    player = Player()..position = size / 2;
    add(player);
  }
  
  // 5. 키보드 입력을 처리하는 함수
  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    // 키가 눌렸을 때만 처리 (키를 누르고 있는 동안 반복되지 않도록)
    if (event is KeyDownEvent) {
      player.moveWithKeyboard(event.logicalKey);
      return KeyEventResult.handled; // 이벤트를 처리했음을 알림
    }
    return KeyEventResult.ignored; // 처리하지 않은 이벤트
  }
}

void main() {
  runApp(GameWidget(game: MyGame()));
}