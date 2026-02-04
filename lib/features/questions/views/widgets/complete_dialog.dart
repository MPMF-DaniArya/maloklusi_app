import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maloklusi_app/features/questions/viewmodels/question_viewmodel.dart';

class CompleteDialog extends StatelessWidget {
  const CompleteDialog({super.key});

  @override
  Widget build(BuildContext context) {
    // Kita find instance viewModel yang sudah ada
    final QuestionViewmodel viewModel = Get.find();

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Ganti Icon Trophy dengan Icon Gigi/Senyum
            Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(
                color: Color(0xFFE1F5FE),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.sentiment_very_satisfied_rounded,
                color: Color(0xFF29B6F6),
                size: 60,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "HEBAT!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF0277BD),
                fontSize: 24,
                fontWeight: FontWeight.w900,
                fontFamily: 'Verdana',
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Terima kasih sudah menyelesaikan kuis kesehatan gigi. Berikut hasilnya:",
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF546E7A)),
            ),
            const SizedBox(height: 24),

            Container(
              height: 150,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: viewModel.questList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          size: 18,
                          color: Color(0xFF29B6F6),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            viewModel.questList[index].selectedAnswer.value,
                            style: const TextStyle(
                              color: Color(0xFF37474F),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.back();
                  viewModel.resetQuest();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFA726),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "ULANGI KUIS",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
