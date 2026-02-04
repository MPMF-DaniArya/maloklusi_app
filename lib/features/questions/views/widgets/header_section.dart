import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maloklusi_app/features/questions/viewmodels/question_viewmodel.dart';

class HeaderSection extends StatelessWidget {
  final QuestionViewmodel viewModel;



  const HeaderSection({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Obx(
        () => Align(
          alignment: AlignmentGeometry.centerLeft,
          child: Text(
            "Pertanyaan ke-${viewModel.currentStep.value + 1} dari ${viewModel.questList.length.toString()}",
            style: textTheme.titleMedium!.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
            // fontFamily: 'Verdana',
          ),
        ),
      ),
    );
  }
}
