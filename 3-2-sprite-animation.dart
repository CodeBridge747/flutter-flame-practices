import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

// 1. CircleComponent 대신 SpriteAnimationComponent를 상속받습니다.
class Player extends SpriteAnimationComponent {
  Player() : super(size: Vector2.all(80));

  @override
  Future<void> onLoad() async {
    // 2. SpriteAnimationData를 설정합니다.
    final animationData = SpriteAnimationData.sequenced(
      amount: 2, // 스프라이트시트에 총 4개의 프레임이 있다.
      stepTime: 0.15, // 각 프레임을 0.15초 동안 보여준다.
      textureSize: Vector2(32, 32), // 각 프레임의 원본 이미지 크기는 32x32 픽셀이다.
    );
    
    // 3. 'bird_animation.png' 파일과 animationData를 사용해 애니메이션을 로드합니다.
    animation = await SpriteAnimation.load('bird_animation.png', animationData);
    
    position = Vector2(100, 100);
    anchor = Anchor.center;
  }
}

class MyFirstGame extends FlameGame {
  @override
  Future<void> onLoad() async {
    // assets 폴더에 접근하기 위해 images.prefix를 설정해줍니다.
    images.prefix = 'assets/images/';
    add(Player());
  }
}

void main() {
  runApp(GameWidget(game: MyFirstGame()));
}