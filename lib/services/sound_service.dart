import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class SoundService {
  static final SoundService _instance = SoundService._internal();
  bool _isInitialized = false;
  AudioPlayer? _testPlayer;
  final Map<String, AudioPlayer> _activeNotes = {};
  late final AudioCache _audioCache;

  factory SoundService() {
    return _instance;
  }

  SoundService._internal() {
    // Initialize AudioCache with the correct base path for web
    _audioCache = AudioCache(
      prefix: kIsWeb ? '' : 'assets/',
    );
  }

  String _getFileName(String noteWithOctave) {
    if (noteWithOctave == 'test') {
      return kIsWeb ? 'web_test' : 'test';
    }
    
    // The note should already be in the correct format (e.g., "Csharp4" or "D5")
    if (!RegExp(r'^[A-G](sharp)?\d+$').hasMatch(noteWithOctave)) {
      throw Exception('Invalid note format: $noteWithOctave');
    }
    
    return kIsWeb ? 'web_$noteWithOctave' : noteWithOctave;
  }

  Future<void> initialize() async {
    if (_isInitialized) {
      print('Sound service already initialized');
      return;
    }
    
    try {
      print('Starting sound service initialization');
      
      // Create and configure test player
      _testPlayer = AudioPlayer();
      await _testPlayer!.setVolume(1.0);
      
      // Test audio playback
      print('Testing audio playback with test sound...');
      final testSource = kIsWeb ? 
          AssetSource('piano_sounds/web_test.mp3') :
          AssetSource('piano_sounds/test.mp3');
      
      await _testPlayer!.play(testSource);
      
      print('Test sound played successfully');
      _isInitialized = true;
      print('Sound service initialized successfully');
    } catch (e, stackTrace) {
      print('Error initializing sound service: $e');
      print('Stack trace: $stackTrace');
      _isInitialized = false;
      rethrow;
    }
  }

  Future<void> stopNote(String note) async {
    final player = _activeNotes[note];
    if (player != null) {
      await player.stop();
      await player.dispose();
      _activeNotes.remove(note);
    }
  }

  Future<void> playNote(String note) async {
    try {
      print('Playing note: $note');
      if (note == 'test' && _testPlayer != null) {
        await _testPlayer!.seek(Duration.zero);
        await _testPlayer!.resume();
        print('Played test sound');
        return;
      }

      // Stop and dispose any existing player for this note
      await stopNote(note);

      final fileName = _getFileName(note);
      final player = AudioPlayer();
      await player.setVolume(1.0);
      await player.setReleaseMode(ReleaseMode.stop);
      
      final source = kIsWeb ?
          AssetSource('piano_sounds/$fileName.mp3') :
          AssetSource('piano_sounds/$fileName.mp3');
          
      await player.play(source);
      
      _activeNotes[note] = player;
      print('Successfully triggered playback for note: $note');
    } catch (e, stackTrace) {
      print('Error playing note $note: $e');
      print('Stack trace: $stackTrace');
    }
  }

  void dispose() {
    _testPlayer?.dispose();
    _testPlayer = null;
    
    for (final player in _activeNotes.values) {
      player.dispose();
    }
    _activeNotes.clear();
    _isInitialized = false;
  }
}
