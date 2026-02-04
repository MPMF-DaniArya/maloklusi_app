import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../viewmodels/question_viewmodel.dart';

class ProgressBar extends StatelessWidget {
  final QuestionViewmodel viewModel;

  const ProgressBar({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        height: 12,
        // Sedikit lebih tebal agar terlihat "chunky"
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: [
            BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 5),
          ],
        ),
        child: Stack(
          children: [
            AnimatedFractionallySizedBox(
              duration: const Duration(milliseconds: 500),
              widthFactor: viewModel.progress,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF4FC3F7),
                      Color(0xFF0288D1),
                    ], // Biru cerah
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
