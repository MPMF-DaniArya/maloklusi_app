import 'dart:ui';
import 'package:flutter/material.dart';

class BackgroundLayer extends StatelessWidget {
  const BackgroundLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF4988C4), // Light Blue 300 (Langit)
              Color(0xFFBDE8F5), // Light Blue 50 (Awan)
            ],
          ),
        ),
      ),
    );
  }
}

// Digunakan sebagai hiasan "Awan" atau "Gelembung"
class AmbientLight extends StatelessWidget {
  final double? top, bottom, left, right;
  final Color color;

  const AmbientLight({
    super.key,
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.color
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top, bottom: bottom, left: left, right: right,
      child: Container(
        width: 250, height: 250,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.4), // Opacity lebih tinggi agar terlihat soft
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
          child: Container(color: Colors.transparent),
        ),
      ),
    );
  }
}