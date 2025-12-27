import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:space_shooter/game/space_game.dart';

class Explosion extends SpriteComponent with HasGameRef<SpaceGame> {
  Explosion({required Vector2 position})
      : super(position: position, size: Vector2(64, 64), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await gameRef.loadSprite('explosion.png');
    // Simple effect: fade out and scale up
    add(
      ScaleEffect.to(
        Vector2.all(1.5),
        EffectController(duration: 0.5),
      ),
    );
    add(
      OpacityEffect.fadeOut(
        EffectController(duration: 0.5),
        onComplete: removeFromParent,
      ),
    );
  }
}
