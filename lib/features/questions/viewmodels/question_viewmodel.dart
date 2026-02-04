import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maloklusi_app/features/questions/models/question_item_model.dart';
import 'package:maloklusi_app/features/questions/prediction_result/prediction_result_screen.dart';
import 'package:maloklusi_app/features/questions/views/widgets/complete_dialog.dart';

import '../../../main.dart';

class QuestionViewmodel extends GetxController {
  final PageController pageController = PageController();
  var currentStep = 0.obs;
  var isCompleted = false.obs;

  // Data Source: Deteksi Dini Maloklusi
  final List<QuestionItemModel> questList = [
    QuestionItemModel(
      id: 1,
      question: "Cek Susunan Gigi",
      description:
          "Coba minta anak tersenyum lebar. Apakah giginya terlihat berjejal atau tumpang tindih?",
      options: [
        "Ya, sangat berjejal",
        "Sedikit berjejal",
        "Tidak, rapi",
        "Ada celah antar gigi",
      ],
    ),
    QuestionItemModel(
      id: 2,
      question: "Posisi Gigitan Depan",
      description:
          "Saat anak menggigit, apakah gigi atasnya sangat maju ke depan dibanding gigi bawah (Gigi Tonggos)?",
      options: [
        "Ya, sangat maju",
        "Sedikit maju",
        "Normal",
        "Gigi bawah yang maju",
      ],
    ),
    QuestionItemModel(
      id: 3,
      question: "Kebiasaan Buruk",
      description:
          "Apakah anak memiliki kebiasaan menghisap ibu jari atau menggigit bibir?",
      options: [
        "Sering sekali",
        "Kadang-kadang",
        "Pernah, tapi sudah berhenti",
        "Tidak pernah",
      ],
    ),
    QuestionItemModel(
      id: 4,
      question: "Gigitan Terbuka",
      description:
          "Saat menggigit, apakah ada rongga/lubang yang tidak menutup antara gigi atas dan bawah bagian depan?",
      options: [
        "Ya, ada celah besar",
        "Ada celah kecil",
        "Tidak, menutup rapat",
        "Tidak yakin",
      ],
    ),
  ];

  // --- COMPUTED PROPERTIES ---
  double get progress => (currentStep.value + 1) / questList.length;

  // --- ACTIONS ---
  void nextLevel() {
    if (questList[currentStep.value].selectedAnswer.value.isEmpty) {
      _showErrorSnackbar();
      return;
    }

    if (currentStep.value < questList.length - 1) {
      currentStep.value++;
      pageController.animateToPage(
        currentStep.value,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutQuart,
      );
    } else {
      _finishQuest();
    }
  }

  void previousLevel() {
    if (currentStep.value > 0) {
      currentStep.value--;
      pageController.animateToPage(
        currentStep.value,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutQuart,
      );
    }
  }

  void setAnswer(int questIndex, String answer) {
    questList[questIndex].selectedAnswer.value = answer;
  }

  void _finishQuest() {
    isCompleted.value = true;
    Get.offAll(PredictionResultScreen());
  }

  void resetQuest() {
    currentStep.value = 0;
    pageController.jumpToPage(0);
    for (var q in questList) {
      q.selectedAnswer.value = '';
    }
  }

  void _showErrorSnackbar() {
    Get.snackbar(
      "Ups!",
      "Yuk, pilih jawaban dulu sebelum lanjut!",
      backgroundColor: Colors.orangeAccent,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      borderRadius: 20,
      icon: const Icon(
        Icons.sentiment_dissatisfied_rounded,
        color: Colors.white,
      ),
    );
  }
}
