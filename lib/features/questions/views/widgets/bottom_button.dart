import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../viewmodels/question_viewmodel.dart';

class BottomButton extends StatelessWidget {
  final QuestionViewmodel viewModel;

  const BottomButton({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        children: [
          Obx(
            () => viewModel.currentStep.value > 0
                ? InkWell(
                    onTap: viewModel.previousLevel,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: Color(0xFF0288D1),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          if (viewModel.currentStep.value > 0) const SizedBox(width: 16),

          Expanded(
            child: Obx(() {
              bool isLast =
                  viewModel.currentStep.value == viewModel.questList.length - 1;
              return InkWell(
                onTap: viewModel.nextLevel,
                child: Container(
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isLast
                          ? [
                              const Color(0xFF66BB6A),
                              const Color(0xFF43A047),
                            ] // Hijau Sukses
                          : [
                              const Color(0xFFFFA726),
                              const Color(0xFFFF7043),
                            ], // Orange Semangat
                    ),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: (isLast ? Colors.green : Colors.orange)
                            .withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      isLast ? "SELESAI" : "LANJUT",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
