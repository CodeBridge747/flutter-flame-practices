import 'dart:ui';
import 'package:flame/collisions.dart'; // 충돌 감지 관련 모든 기능이 여기에 있습니다.
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// [규칙 2] 플레이어 컴포넌트가 충돌에 참여하겠다고 선언 (CollisionCallbacks)
class Player extends RectangleComponent with KeyboardHandler, CollisionCallbacks {
  final double _speed = 200.0;
  Vector2 _direction = Vector2.zero();

  Player() : super(size: Vector2.all(50), paint: Paint()..color = Colors.blue, anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    position = (findGame()! as MyGame).size / 2;
    // [규칙 3] 플레이어에게 사각형 히트박스(투명 갑옷)를 추가합니다.
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += _direction * _speed * dt;
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    _direction = Vector2.zero();
    if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) _direction.x = -1;
    if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) _direction.x = 1;
    if (keysPressed.contains(LogicalKeyboardKey.arrowUp)) _direction.y = -1;
    if (keysPressed.contains(LogicalKeyboardKey.arrowDown)) _direction.y = 1;
    return true;
  }

  // 4. 충돌이 시작되는 순간 호출되는 함수입니다.
  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    // 충돌한 상대(other)가 Coin 클래스인지 확인합니다.
    if (other is Coin) {
      // 맞다면, 상대방(코인)을 게임에서 제거(퇴장)시킵니다.
      other.removeFromParent();
      print('코인을 획득했습니다! 점수 +10');
    }
  }
}

// [규칙 2] 코인 컴포넌트도 충돌에 참여하겠다고 선언 (CollisionCallbacks).
class Coin extends RectangleComponent with CollisionCallbacks {
  Coin({super.position}) : super(size: Vector2.all(30), paint: Paint()..color = Colors.yellow);

  @override
  Future<void> onLoad() async {
    // [규칙 3] 코인에게도 히트박스를 추가합니다.
    add(RectangleHitbox());
  }
}


// [규칙 1] 게임 세상에 물리 법칙을 선언합니다 (HasCollisionDetection).
class MyGame extends FlameGame with HasCollisionDetection, HasKeyboardHandlerComponents {
  @override
  Future<void> onLoad() async {
    // 플레이어와 코인 3개를 게임 세상에 추가합니다.
    add(Player());
    add(Coin(position: Vector2(100, 100)));
    add(Coin(position: Vector2(size.x - 100, 100)));
    add(Coin(position: Vector2(size.x / 2, size.y - 100)));
  }
}


void main() {
  runApp(GameWidget(game: MyGame()));
}