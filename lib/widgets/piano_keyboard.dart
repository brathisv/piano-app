import 'package:flutter/material.dart';
import '../services/sound_service.dart';
import 'piano_key.dart';

class PianoKeyboard extends StatefulWidget {
  final Function(String)? onNotePlayed;

  const PianoKeyboard({
    super.key,
    this.onNotePlayed,
  });

  @override
  State<PianoKeyboard> createState() => _PianoKeyboardState();
}

class _PianoKeyboardState extends State<PianoKeyboard> {
  static final SoundService _soundService = SoundService();
  bool _isInitialized = false;
  bool _userInteracted = false;
  int _currentOctave = 4; // Default octave
  static const int minOctave = 0;
  static const int maxOctave = 7;

  @override
  void initState() {
    super.initState();
    print('PianoKeyboard initState');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('Post frame callback - initializing sound service');
      _initializeSoundService();
    });
  }

  Future<void> _ensureUserInteraction() async {
    if (!_userInteracted) {
      _userInteracted = true;
      await _initializeSoundService();
    }
  }

  Future<void> _initializeSoundService() async {
    try {
      print('Starting sound service initialization...');
      await _soundService.initialize();
      print('Sound service initialization completed');
      setState(() => _isInitialized = true);
    } catch (e) {
      print('Error initializing sound service: $e');
      setState(() => _isInitialized = false);
    }
  }

  Future<void> _handleNotePressed(String note) async {
    print('Note pressed: $note, Octave: $_currentOctave, Initialized: $_isInitialized');
    await _ensureUserInteraction();
    if (_isInitialized) {
      final normalizedNote = note.replaceAll('#', 'sharp');
      final noteWithOctave = '$normalizedNote$_currentOctave';
      await _soundService.playNote(noteWithOctave);
      widget.onNotePlayed?.call(noteWithOctave);
    } else {
      print('Sound service not initialized yet, reinitializing...');
      await _initializeSoundService();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text('Loading piano sounds...'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                print('Testing sound...');
                await _ensureUserInteraction();
                await _soundService.playNote('test');
              },
              child: const Text('Test Sound'),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Octave selector
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            children: [
              Text(
                'Octave: $_currentOctave',
                style: const TextStyle(fontSize: 16),
              ),
              Expanded(
                child: Slider(
                  value: _currentOctave.toDouble(),
                  min: minOctave.toDouble(),
                  max: maxOctave.toDouble(),
                  divisions: maxOctave - minOctave,
                  label: _currentOctave.toString(),
                  onChanged: (value) {
                    setState(() {
                      _currentOctave = value.round();
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        // Piano keyboard
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final whiteKeyWidth = constraints.maxWidth / 7;
              final blackKeyWidth = whiteKeyWidth * 0.6;
              final keyHeight = constraints.maxHeight;
              final blackKeyHeight = keyHeight * 0.6;

        return Stack(
          children: [
            Row(
              children: [
                PianoKey(
                  label: 'C',
                  onPressed: () => _handleNotePressed('C'),
                ),
                PianoKey(
                  label: 'D',
                  onPressed: () => _handleNotePressed('D'),
                ),
                PianoKey(
                  label: 'E',
                  onPressed: () => _handleNotePressed('E'),
                ),
                PianoKey(
                  label: 'F',
                  onPressed: () => _handleNotePressed('F'),
                ),
                PianoKey(
                  label: 'G',
                  onPressed: () => _handleNotePressed('G'),
                ),
                PianoKey(
                  label: 'A',
                  onPressed: () => _handleNotePressed('A'),
                ),
                PianoKey(
                  label: 'B',
                  onPressed: () => _handleNotePressed('B'),
                ),
              ].expand((key) {
                return [
                  Expanded(
                    child: SizedBox(
                      height: keyHeight,
                      child: key,
                    ),
                  ),
                ];
              }).toList(),
            ),
            Row(
              children: [
                SizedBox(width: whiteKeyWidth - (blackKeyWidth / 2)),
                SizedBox(
                  width: blackKeyWidth,
                  height: blackKeyHeight,
                  child: PianoKey(
                    label: 'C#',
                    isBlack: true,
                    onPressed: () => _handleNotePressed('C#'),
                  ),
                ),
                SizedBox(width: whiteKeyWidth - blackKeyWidth),
                SizedBox(
                  width: blackKeyWidth,
                  height: blackKeyHeight,
                  child: PianoKey(
                    label: 'D#',
                    isBlack: true,
                    onPressed: () => _handleNotePressed('D#'),
                  ),
                ),
                SizedBox(width: whiteKeyWidth),
                SizedBox(width: whiteKeyWidth - (blackKeyWidth / 2)),
                SizedBox(
                  width: blackKeyWidth,
                  height: blackKeyHeight,
                  child: PianoKey(
                    label: 'F#',
                    isBlack: true,
                    onPressed: () => _handleNotePressed('F#'),
                  ),
                ),
                SizedBox(width: whiteKeyWidth - blackKeyWidth),
                SizedBox(
                  width: blackKeyWidth,
                  height: blackKeyHeight,
                  child: PianoKey(
                    label: 'G#',
                    isBlack: true,
                    onPressed: () => _handleNotePressed('G#'),
                  ),
                ),
                SizedBox(width: whiteKeyWidth - blackKeyWidth),
                SizedBox(
                  width: blackKeyWidth,
                  height: blackKeyHeight,
                  child: PianoKey(
                    label: 'A#',
                    isBlack: true,
                    onPressed: () => _handleNotePressed('A#'),
                  ),
                ),
              ],
            ),
          ],
        );
            },
          ),
        ),
      ],
    );
  }
}
