import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sound Button App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SoundButtonPage(),
    );
  }
}

class SoundButtonPage extends StatefulWidget {
  const SoundButtonPage({super.key});

  @override
  State<SoundButtonPage> createState() => _SoundButtonPageState();
}

class _SoundButtonPageState extends State<SoundButtonPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPressed = false;

  Future<void> _playSound() async {
    try {
      setState(() => _isPressed = true);
      await _audioPlayer.play(AssetSource('sounds/fahhhhh.mp3'));
      
      // Reset the pressed state after a short delay
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) {
          setState(() => _isPressed = false);
        }
      });
    } catch (e) {
      debugPrint('Error playing sound: $e');
      setState(() => _isPressed = false);
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: GestureDetector(
          onTapDown: (_) => _playSound(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.red,
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withOpacity(_isPressed ? 0.8 : 0.5),
                  blurRadius: _isPressed ? 30 : 20,
                  spreadRadius: _isPressed ? 10 : 5,
                ),
              ],
            ),
            child: Center(
              child: Text(
                'FAAH',
                style: TextStyle(
                  fontSize: _isPressed ? 32 : 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}