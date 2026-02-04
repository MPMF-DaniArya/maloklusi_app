import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maloklusi_app/features/questions/models/question_item_model.dart';
import 'package:maloklusi_app/features/questions/viewmodels/question_viewmodel.dart';

class QuestionCard extends StatelessWidget {
  final QuestionItemModel quest;
  final int index;
  final QuestionViewmodel viewModel;

  const QuestionCard({
    super.key,
    required this.quest,
    required this.index,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Kartu Pertanyaan Putih
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0288D1).withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE1F5FE),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "PERTANYAAN #${index + 1}",
                    style: const TextStyle(
                      color: Color(0xFF0288D1),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  quest.question,
                  style: const TextStyle(
                    color: Color(0xFF263238), // Hitam Abu
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  quest.description,
                  style: const TextStyle(
                    color: Color(0xFF78909C), // Abu-abu
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          ...quest.options.map((option) {
            return _OptionTile(
              text: option,
              quest: quest,
              onTap: () => viewModel.setAnswer(index, option),
            );
          }),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String text;
  final QuestionItemModel quest;
  final VoidCallback onTap;

  const _OptionTile({
    required this.text,
    required this.quest,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool isSelected = quest.selectedAnswer.value == text;

      return GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFFE1F5FE) // Light Blue background saat dipilih
                : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? const Color(0xFF29B6F6) : Colors.transparent,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? const Color(0xFF29B6F6).withOpacity(0.3)
                    : const Color(0xFF90A4AE).withOpacity(0.1),
                blurRadius: isSelected ? 10 : 5,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Icon Bulat
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? const Color(0xFF29B6F6)
                      : const Color(0xFFECEFF1),
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 18, color: Colors.white)
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    color: isSelected
                        ? const Color(0xFF01579B)
                        : const Color(0xFF455A64),
                    fontSize: 16,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
