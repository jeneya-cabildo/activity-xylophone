import 'package:flutter/material.dart';
import 'dart:html' as html;

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      backgroundColor: Color(0xFFF0F0F0),
      body: XylophonePage(),
    ),
  ));
}

class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key});

  @override
  State<XylophonePage> createState() => _XylophonePageState();
}

class _XylophonePageState extends State<XylophonePage> {
  void playSound(int number) {
    final audio = html.AudioElement('assets/sounds/music$number.mp3');
    audio.play();
  }

  Widget buildButton(Color color, int sound) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: GestureDetector(
          onTap: () => playSound(sound),
          child: Container(
            height: 65,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 260,
        padding: const EdgeInsets.fromLTRB(12, 18, 12, 26),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: const Color(0xFF3D2D8D),
            width: 3,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 20,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // Top notch
            Container(
              width: 55,
              height: 7,
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 14),

            // Title
            const Text(
              "SOUND  BORED",
              style: TextStyle(
                fontSize: 15,
                letterSpacing: 2.5,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 10),

            // Row 1 - Greens
            Row(
              children: [
                buildButton(const Color(0xFF4CAF50), 1),
                buildButton(const Color(0xFF66BB6A), 2),
                buildButton(const Color(0xFFA5D6A7), 3),
              ],
            ),

            // Row 2 - Oranges
            Row(
              children: [
                buildButton(const Color(0xFFFFCC80), 4),
                buildButton(const Color(0xFFFFA726), 5),
                buildButton(const Color(0xFFFF9800), 6),
              ],
            ),

            // Row 3 - Reds/Pinks
            Row(
              children: [
                buildButton(const Color(0xFFEF5350), 7),
                buildButton(const Color(0xFFEF9A9A), 8),
                buildButton(const Color(0xFFF8BBD9), 9),
              ],
            ),

            // Row 4 - Blues
            Row(
              children: [
                buildButton(const Color(0xFF90CAF9), 10),
                buildButton(const Color(0xFF42A5F5), 11),
                buildButton(const Color(0xFF1565C0), 12),
              ],
            ),

          ],
        ),
      ),
    );
  }
}