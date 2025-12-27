import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:space_shooter/game/bullet.dart';
import 'package:space_shooter/game/space_game.dart';

class Player extends SpriteComponent with HasGameRef<SpaceGame>, CollisionCallbacks {
  double _moveDirection = 0;
  final double _speed = 300;

  Player() : super(size: Vector2(64, 64), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await gameRef.loadSprite('spaceship.png');
    position = Vector2(gameRef.size.x / 2, gameRef.size.y - 100);
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.x += _moveDirection * _speed * dt;
    position.x = position.x.clamp(size.x / 2, gameRef.size.x - size.x / 2);
  }

  void move(double delta) {
    _moveDirection = delta > 0 ? 1 : -1;
    // Reset movement after a short delay or keep it continuous based on drag?
    // For drag update, delta gives the change since last frame. 
    // If we want direct 1:1 movement with finger:
    position.x += delta; 
    _moveDirection = 0; // We handle direct position update here for drag
  }

  void stopMoving() {
    _moveDirection = 0;
  }

  void shoot() {
    final bullet = Bullet(position: position + Vector2(0, -size.y / 2));
    gameRef.add(bullet);
    // Play sound if available
    // try {
    //   FlameAudio.play('shoot.wav');
    // } catch (e) {
    //   print('Audio not found');
    // }
  }
}
