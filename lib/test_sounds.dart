import 'package:flutter/material.dart';
import 'services/sound_service.dart';

void main() {
  runApp(const TestSoundsApp());
}

class TestSoundsApp extends StatelessWidget {
  const TestSoundsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const TestSoundsScreen(),
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
    );
  }
}

class TestSoundsScreen extends StatefulWidget {
  const TestSoundsScreen({super.key});

  @override
  State<TestSoundsScreen> createState() => _TestSoundsScreenState();
}

class _TestSoundsScreenState extends State<TestSoundsScreen> {
  final SoundService _soundService = SoundService();
  int _currentOctave = 4;
  final List<String> _notes = [
    'C', 'Csharp', 'D', 'Dsharp', 'E', 'F',
    'Fsharp', 'G', 'Gsharp', 'A', 'Asharp', 'B'
  ];

  @override
  void initState() {
    super.initState();
    _soundService.initialize();
  }

  void _playNote(String note) {
    _soundService.playNote('$note$_currentOctave');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Piano Sound Test'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Octave: '),
                DropdownButton<int>(
                  value: _currentOctave,
                  items: List.generate(8, (index) => 
                    DropdownMenuItem(
                      value: index,
                      child: Text('$index'),
                    )
                  ),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _currentOctave = value;
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 2.0,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final note = _notes[index];
                final isSharp = note.contains('sharp');
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSharp ? Colors.black87 : Colors.white,
                    foregroundColor: isSharp ? Colors.white : Colors.black87,
                  ),
                  onPressed: () => _playNote(note),
                  child: Text(note),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}