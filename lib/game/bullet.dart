import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:space_shooter/game/asteroid.dart';
import 'package:space_shooter/game/space_game.dart';

class Bullet extends SpriteComponent with HasGameRef<SpaceGame>, CollisionCallbacks {
  final double _speed = 500;

  Bullet({required Vector2 position})
      : super(position: position, size: Vector2(10, 20), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await gameRef.loadSprite('bullet.png');
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.y -= _speed * dt;

    if (position.y < -height) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Asteroid) {
      removeFromParent();
      other.destroy();
      gameRef.increaseScore();
    }
  }
}
