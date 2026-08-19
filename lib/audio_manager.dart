import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioManager {
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;

  AudioManager._internal();

  Map<String, List<int>> _keyDefines = {};
  final List<AudioPlayer> _players = [];
  int _currentPlayerIndex = 0;
  final int _poolSize = 8; // 8 players for polyphony
  bool _isReady = false;

  Future<void> init() async {
    try {
      // Load config.json
      final String configString = await rootBundle.loadString(
        'assets/sounds/config.json',
      );
      final Map<String, dynamic> configJson = json.decode(configString);
      final Map<String, dynamic> defines = configJson['defines'];

      _keyDefines = defines.map((key, value) {
        final List<dynamic> list = value as List<dynamic>;
        return MapEntry(key, [list[0] as int, list[1] as int]);
      });

      // Initialize audio players
      for (int i = 0; i < _poolSize; i++) {
        final player = AudioPlayer();
        // Do not await setSourceAsset to prevent Web blocking on startup
        player.setSourceAsset('sounds/sound.ogg');
        player.setPlayerMode(PlayerMode.lowLatency);
        _players.add(player);
      }
      _isReady = true;
    } catch (e) {
      debugPrint('Error initializing audio: $e');
    }
  }

  void playKeySound(String label) {
    if (!_isReady || _keyDefines.isEmpty) return;

    // Map the label to a keycode if possible, otherwise pick a random key sound
    String? keycode = _getKeyCode(label);

    List<int>? soundInfo;
    if (keycode != null && _keyDefines.containsKey(keycode)) {
      soundInfo = _keyDefines[keycode];
    }

    // Fallback to random if not found
    if (soundInfo == null) {
      final keys = _keyDefines.keys.toList();
      final randomKey = keys[Random().nextInt(keys.length)];
      soundInfo = _keyDefines[randomKey];
    }

    if (soundInfo != null) {
      final offset = soundInfo[0];
      final duration = soundInfo[1];

      final player = _players[_currentPlayerIndex];
      _currentPlayerIndex = (_currentPlayerIndex + 1) % _poolSize;

      _playSegment(player, offset, duration);
    }
  }

  Future<void> _playSegment(
    AudioPlayer player,
    int offset,
    int duration,
  ) async {
    try {
      // Use play with position to avoid Web timeout on seek when stopped.
      await player.play(
        AssetSource('sounds/sound.ogg'),
        position: Duration(milliseconds: offset),
      );

      // Stop after duration
      Future.delayed(Duration(milliseconds: duration), () async {
        if (player.state == PlayerState.playing) {
          await player.pause();
        }
      });
    } catch (e) {
      debugPrint('Error playing segment: $e');
    }
  }

  String? _getKeyCode(String label) {
    switch (label) {
      case '0': return '48';
      case '1': return '49';
      case '2': return '50';
      case '3': return '51';
      case '4': return '52';
      case '5': return '53';
      case '6': return '20'; // User prefers different sound for 6
      case '7': return '55';
      case '8': return '56';
      case '9': return '21'; // User prefers different sound for 9
      case 'C': return '27';
      case 'DEL': return '8';
      case '=': return '13';
      case '+': return '81'; // Map to consistent existing key instead of Numpad
      case '-': return '33'; // Changed based on user preference (was 82)
      case '*': return '83'; // Map to consistent existing key
      case '/': return '87'; // Map to consistent existing key
      case '.': return '42'; // Changed based on user preference again
      case 'EXP': return '32';
      default: return null;
    }
  }
}
