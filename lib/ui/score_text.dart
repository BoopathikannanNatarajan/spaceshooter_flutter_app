import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:space_shooter/game/space_game.dart';

class ScoreText extends PositionComponent with HasGameRef<SpaceGame> {
  late TextComponent _textComponent;

  ScoreText() : super(position: Vector2(20, 50));

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _textComponent = TextComponent(
      text: 'Score: 0',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    add(_textComponent);
  }

  @override
  void update(double dt) {
    super.update(dt);
    _textComponent.text = 'Score: ${gameRef.score}';
  }
}
