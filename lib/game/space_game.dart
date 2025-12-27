import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/material.dart';
import 'package:space_shooter/game/asteroid.dart';
import 'package:space_shooter/game/bullet.dart';
import 'package:space_shooter/game/player.dart';
import 'package:space_shooter/ui/game_over.dart';
import 'package:space_shooter/ui/health_bar.dart';
import 'package:space_shooter/ui/score_text.dart';

class SpaceGame extends FlameGame with HasCollisionDetection, PanDetector {
  late Player player;

  int score = 0;
  int health = 3;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Load background
    final parallax = await loadParallaxComponent(
      [
        ParallaxImageData('starfield.png'),
      ],
      baseVelocity: Vector2(0, -50),
      repeat: ImageRepeat.repeat,
      fill: LayerFill.width,
    );
    add(parallax);

    // Add player
    player = Player();
    add(player);

    // Add asteroid spawner
    add(AsteroidSpawner());

    // Add UI
    add(ScoreText());
    add(HealthBar());
  }

  @override
  void onPanUpdate(DragUpdateInfo info) {
    player.move(info.delta.global.x);
  }

  @override
  void onPanEnd(DragEndInfo info) {
    player.stopMoving();
  }

  void increaseScore() {
    score += 10;
  }

  void decreaseHealth() {
    health -= 1;
    if (health <= 0) {
      pauseEngine();
      overlays.add(GameOver.id);
    }
  }

  void reset() {
    score = 0;
    health = 3;
    
    children.whereType<Asteroid>().forEach((asteroid) => asteroid.removeFromParent());
    children.whereType<Bullet>().forEach((bullet) => bullet.removeFromParent());
    
    player.position = Vector2(size.x / 2, size.y - 100);
    resumeEngine();
  }
}
