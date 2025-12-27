import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:space_shooter/game/space_game.dart';

class HealthBar extends PositionComponent with HasGameRef<SpaceGame> {
  late TextComponent _textComponent;

  HealthBar() : super();

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    // Position will be set by parent or in update to stay on right
    position = Vector2(gameRef.size.x - 150, 50);
    
    _textComponent = TextComponent(
      text: 'Health: 3',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.red,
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
    _textComponent.text = 'Health: ${gameRef.health}';
  }
}
