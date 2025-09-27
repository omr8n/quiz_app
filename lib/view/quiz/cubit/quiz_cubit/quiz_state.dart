// import 'package:equatable/equatable.dart';

// class QuizState extends Equatable {
//   final int questionIndex;
//   final int selectedAnswerIndex;
//   final List<int> answers;
//   final int seconds;
//   final int totalQuestions;

//   const QuizState({
//     this.questionIndex = 0,
//     this.selectedAnswerIndex = -1,
//     this.answers = const [],
//     this.seconds = 30,
//     this.totalQuestions = 0,
//   });

//   QuizState copyWith({
//     int? questionIndex,
//     int? selectedAnswerIndex,
//     List<int>? answers,
//     int? seconds,
//     int? totalQuestions,
//   }) {
//     return QuizState(
//       questionIndex: questionIndex ?? this.questionIndex,
//       selectedAnswerIndex: selectedAnswerIndex ?? this.selectedAnswerIndex,
//       answers: answers ?? this.answers,
//       seconds: seconds ?? this.seconds,
//       totalQuestions: totalQuestions ?? this.totalQuestions,
//     );
//   }

//   @override
//   List<Object?> get props => [
//     questionIndex,
//     selectedAnswerIndex,
//     answers,
//     seconds,
//     totalQuestions,
//   ];
// }

// lib/view/quiz/cubit/quiz_cubit/quiz_state.dart

class QuizState {
  final int seconds;
  final int questionIndex;
  final int totalQuestions;
  final int selectedAnswerIndex;
  final List<int> answers;

  const QuizState({
    this.seconds = 30,
    this.questionIndex = 0,
    this.totalQuestions = 0,
    this.selectedAnswerIndex = -1,
    this.answers = const [],
  });

  QuizState copyWith({
    int? seconds,
    int? questionIndex,
    int? totalQuestions,
    int? selectedAnswerIndex,
    List<int>? answers,
  }) {
    return QuizState(
      seconds: seconds ?? this.seconds,
      questionIndex: questionIndex ?? this.questionIndex,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      selectedAnswerIndex: selectedAnswerIndex ?? this.selectedAnswerIndex,
      answers: answers ?? List<int>.from(this.answers),
    );
  }

  @override
  String toString() {
    return 'QuizState(seconds: $seconds, questionIndex: $questionIndex, totalQuestions: $totalQuestions, selectedAnswerIndex: $selectedAnswerIndex, answers: $answers)';
  }
}
