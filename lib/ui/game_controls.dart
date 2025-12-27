import 'package:flutter/material.dart';
import 'package:space_shooter/game/space_game.dart';

class GameControls extends StatelessWidget {
  static const String id = 'GameControls';
  final SpaceGame game;

  const GameControls({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Fire Button (Bottom Right)
        Positioned(
          bottom: 50,
          right: 30,
          child: GestureDetector(
            onTap: () {
              game.player.shoot();
            },
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.5),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(Icons.fireplace, color: Colors.white, size: 40),
            ),
          ),
        ),
        // Optional Left/Right Arrows (Bottom Left)
        Positioned(
          bottom: 50,
          left: 30,
          child: Row(
            children: [
              GestureDetector(
                onTapDown: (_) => game.player.move(-20), // Tap to move small step
                // For continuous movement, we'd need a timer or hold detection.
                // Since drag is the primary control, simple tap buttons are fine for "optional" requirement.
                // Or better: simulate drag while held.
                // For simplicity in this prototype, let's just make them move a fixed distance or rely on drag.
                // Let's implement a simple "hold to move" logic if possible, or just simple tap.
                // Given "Drag left/right" is the main control, these can be simple tap-to-nudge buttons.
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.5),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                ),
              ),
              const SizedBox(width: 20),
              GestureDetector(
                onTapDown: (_) => game.player.move(20),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.5),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.arrow_forward, color: Colors.white, size: 30),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
