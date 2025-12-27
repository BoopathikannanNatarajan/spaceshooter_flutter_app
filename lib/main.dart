import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:space_shooter/game/space_game.dart';
import 'package:space_shooter/ui/game_controls.dart';
import 'package:space_shooter/ui/game_over.dart';

void main() {
  runApp(const SpaceShooterApp());
}

class SpaceShooterApp extends StatelessWidget {
  const SpaceShooterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Space Shooter',
      theme: ThemeData.dark(),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget<SpaceGame>.controlled(
        gameFactory: SpaceGame.new,
        overlayBuilderMap: {
          GameOver.id: (context, game) => GameOver(game: game),
          GameControls.id: (context, game) => GameControls(game: game),
        },
        initialActiveOverlays: const [GameControls.id],
      ),
    );
  }
}
