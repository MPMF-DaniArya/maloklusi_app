import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maloklusi_app/features/questions/viewmodels/question_viewmodel.dart';
import 'package:maloklusi_app/features/questions/viewmodels/question_viewmodel.dart';
import 'package:maloklusi_app/features/questions/views/widgets/bottom_button.dart';
import 'package:maloklusi_app/features/questions/views/widgets/header_section.dart';
import 'package:maloklusi_app/features/questions/views/widgets/progress_bar.dart';
import 'package:maloklusi_app/features/questions/views/widgets/question_card.dart';
import 'package:maloklusi_app/main.dart';
import 'package:maloklusi_app/utils/shared_widgets/background_layer.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi ViewModel
    final QuestionViewmodel viewModel = Get.put(QuestionViewmodel());

    return Scaffold(
      body: Stack(
        children: [
          // 1. Layer Latar Belakang
          const BackgroundLayer(),
          // Awan/Cahaya Putih Lembut
          const AmbientLight(bottom: -70, left: 100, color: Color(0xFF4988C4)),
          // 2. Layer Konten
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),

                // Header
                HeaderSection(viewModel: viewModel,),

                const SizedBox(height: 8),

                // Progress Bar
                ProgressBar(viewModel: viewModel),

                // Area Form / Kartu
                Expanded(
                  child: PageView.builder(
                    controller: viewModel.pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: viewModel.questList.length,
                    itemBuilder: (context, index) {
                      return QuestionCard(
                        quest: viewModel.questList[index],
                        index: index,
                        viewModel: viewModel,
                      );
                    },
                  ),
                ),

                // Navigasi Bawah
                BottomButton(viewModel: viewModel),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
