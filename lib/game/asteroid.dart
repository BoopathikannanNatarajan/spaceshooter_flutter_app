import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:space_shooter/game/explosion.dart';
import 'package:space_shooter/game/player.dart';
import 'package:space_shooter/game/space_game.dart';

class Asteroid extends SpriteComponent with HasGameRef<SpaceGame>, CollisionCallbacks {
  final double _speed;

  Asteroid({required Vector2 position, required double speed})
      : _speed = speed,
        super(position: position, size: Vector2(48, 48), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await gameRef.loadSprite('asteroid.png');
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.y += _speed * dt;

    if (position.y > gameRef.size.y + height) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Player) {
      destroy();
      gameRef.decreaseHealth();
    }
  }

  void destroy() {
    removeFromParent();
    gameRef.add(Explosion(position: position));
  }
}

class AsteroidSpawner extends Component with HasGameRef<SpaceGame> {
  late Timer _timer;
  final Random _random = Random();

  AsteroidSpawner() : super();

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _timer = Timer(1.5, repeat: true, onTick: _spawnAsteroid);
    _timer.start();
  }

  @override
  void update(double dt) {
    super.update(dt);
    _timer.update(dt);
  }

  void _spawnAsteroid() {
    final x = _random.nextDouble() * (gameRef.size.x - 48) + 24;
    final speed = _random.nextDouble() * 200 + 100;
    gameRef.add(Asteroid(position: Vector2(x, -50), speed: speed));
  }
}
