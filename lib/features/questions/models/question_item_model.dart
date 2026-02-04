import 'package:get/get.dart';

class QuestionItemModel {
  final int id;
  final String question;
  final String description;
  final List<String> options;

  RxString selectedAnswer = ''.obs;

  QuestionItemModel({
    required this.id,
    required this.question,
    required this.description,
    required this.options,
  });
}