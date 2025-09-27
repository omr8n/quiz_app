// // // // // import 'dart:async';
// // // // // import 'package:flutter_bloc/flutter_bloc.dart';
// // // // // import 'quiz_state.dart';
// // // // // import 'package:quiz_app/core/resources/const_values.dart';

// // // // // class QuizCubit extends Cubit<QuizState> {
// // // // //   QuizCubit() : super(const QuizState());

// // // // //   Timer? _timer;
// // // // //   static const int maxSeconds = 30;

// // // // //   void initQuiz() {
// // // // //     emit(state.copyWith(totalQuestions: ConstValue.questionList.length));
// // // // //     startTimer();
// // // // //   }

// // // // //   void startTimer() {
// // // // //     _timer?.cancel();
// // // // //     emit(state.copyWith(seconds: maxSeconds));

// // // // //     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
// // // // //       final newSeconds = state.seconds - 1;
// // // // //       if (newSeconds <= 0) {
// // // // //         timer.cancel();
// // // // //         nextQuestion();
// // // // //       } else {
// // // // //         emit(state.copyWith(seconds: newSeconds));
// // // // //       }
// // // // //     });
// // // // //   }

// // // // //   void selectAnswer(int index) {
// // // // //     final updatedAnswers = List<int>.from(state.answers);
// // // // //     if (state.questionIndex == updatedAnswers.length) {
// // // // //       updatedAnswers.add(index);
// // // // //     } else {
// // // // //       updatedAnswers[state.questionIndex] = index;
// // // // //     }
// // // // //     emit(state.copyWith(selectedAnswerIndex: index, answers: updatedAnswers));
// // // // //   }

// // // // //   void nextQuestion() {
// // // // //     _timer?.cancel();
// // // // //     if (state.questionIndex < ConstValue.questionList.length - 1) {
// // // // //       emit(
// // // // //         state.copyWith(
// // // // //           questionIndex: state.questionIndex + 1,
// // // // //           selectedAnswerIndex: -1,
// // // // //         ),
// // // // //       );
// // // // //       startTimer();
// // // // //     } else {
// // // // //       // خلص الكويز -> تروح لشاشة النتائج
// // // // //       // TODO: Add navigation
// // // // //     }
// // // // //   }

// // // // //   @override
// // // // //   Future<void> close() {
// // // // //     _timer?.cancel();
// // // // //     return super.close();
// // // // //   }
// // // // // }
// // // // import 'dart:async';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:flutter_bloc/flutter_bloc.dart';
// // // // import 'package:quiz_app/core/resources/routes_manager.dart';
// // // // import 'package:quiz_app/core/resources/strings_values.dart';
// // // // import 'quiz_state.dart';
// // // // import 'package:quiz_app/core/resources/const_values.dart';

// // // // class QuizCubit extends Cubit<QuizState> {
// // // //   QuizCubit() : super(const QuizState());

// // // //   Timer? _timer;
// // // //   static const int maxSeconds = 30;
// // // //   bool _isClosed = false; // ✅ علامة للتحقق

// // // //   void initQuiz() {
// // // //     if (_isClosed) return; // لا نفعل شيء إذا كان مغلقًا
// // // //     emit(state.copyWith(totalQuestions: ConstValue.questionList.length));
// // // //     startTimer();
// // // //   }

// // // //   void startTimer() {
// // // //     if (_isClosed) return; // لا نفعل شيء إذا كان مغلقًا
// // // //     _timer?.cancel();
// // // //     emit(state.copyWith(seconds: maxSeconds));

// // // //     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
// // // //       if (_isClosed) {
// // // //         timer.cancel();
// // // //         return;
// // // //       }

// // // //       final newSeconds = state.seconds - 1;
// // // //       if (newSeconds <= 0) {
// // // //         timer.cancel();
// // // //         nextQuestion();
// // // //       } else {
// // // //         emit(state.copyWith(seconds: newSeconds));
// // // //       }
// // // //     });
// // // //   }

// // // //   void selectAnswer(int index) {
// // // //     if (_isClosed) return; // لا نفعل شيء إذا كان مغلقًا

// // // //     final List<int> updatedAnswers = List<int>.from(state.answers);
// // // //     if (state.questionIndex == updatedAnswers.length) {
// // // //       updatedAnswers.add(index);
// // // //     } else {
// // // //       updatedAnswers[state.questionIndex] = index;
// // // //     }
// // // //     emit(state.copyWith(selectedAnswerIndex: index, answers: updatedAnswers));
// // // //   }

// // // //   @override
// // // //   Future<void> close() {
// // // //     _isClosed = true; // ✅ نعلم أن Cubit تم إغلاقه
// // // //     _timer?.cancel();
// // // //     return super.close();
// // // //   }
// // // // }
// // // import 'dart:async';
// // // import 'package:flutter/material.dart';
// // // import 'package:flutter_bloc/flutter_bloc.dart';
// // // import 'package:quiz_app/core/resources/routes_manager.dart';
// // // import 'package:quiz_app/core/resources/strings_values.dart';
// // // import 'quiz_state.dart';
// // // import 'package:quiz_app/core/resources/const_values.dart';

// // // class QuizCubit extends Cubit<QuizState> {
// // //   QuizCubit() : super(const QuizState());

// // //   Timer? _timer;
// // //   static const int maxSeconds = 30;
// // //   bool _isClosed = false;

// // //   void initQuiz() {
// // //     if (_isClosed) return;
// // //     emit(state.copyWith(totalQuestions: ConstValue.questionList.length));
// // //     startTimer();
// // //   }

// // //   void startTimer() {
// // //     if (_isClosed) return;
// // //     _timer?.cancel();
// // //     emit(state.copyWith(seconds: maxSeconds));

// // //     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
// // //       if (_isClosed) {
// // //         timer.cancel();
// // //         return;
// // //       }

// // //       final newSeconds = state.seconds - 1;
// // //       if (newSeconds <= 0) {
// // //         timer.cancel();
// // //         goToNextQuestionInternal();
// // //       } else {
// // //         emit(state.copyWith(seconds: newSeconds));
// // //       }
// // //     });
// // //   }

// // //   void selectAnswer(int index) {
// // //     if (_isClosed) return;

// // //     final List<int> updatedAnswers = List<int>.from(state.answers);
// // //     if (state.questionIndex == updatedAnswers.length) {
// // //       updatedAnswers.add(index);
// // //     } else {
// // //       updatedAnswers[state.questionIndex] = index;
// // //     }
// // //     emit(state.copyWith(selectedAnswerIndex: index, answers: updatedAnswers));
// // //   }

// // //   void goToNextQuestion(
// // //     BuildContext context,
// // //     String name,
// // //     List<int> listCorrectAnswer,
// // //   ) {
// // //     if (_isClosed) return;

// // //     _timer?.cancel();

// // //     if (state.questionIndex < ConstValue.questionList.length - 1) {
// // //       emit(
// // //         state.copyWith(
// // //           questionIndex: state.questionIndex + 1,
// // //           selectedAnswerIndex: -1,
// // //         ),
// // //       );
// // //       startTimer();
// // //     } else {
// // //       Navigator.pushReplacementNamed(
// // //         context,
// // //         RoutesName.kAnswerScreen,
// // //         arguments: {
// // //           StringsValues.kName: name,
// // //           StringsValues.kListCorrectAnswer: listCorrectAnswer,
// // //         },
// // //       );
// // //     }
// // //   }

// // //   void goToNextQuestionInternal() {
// // //     if (_isClosed) return;

// // //     if (state.questionIndex < ConstValue.questionList.length - 1) {
// // //       emit(
// // //         state.copyWith(
// // //           questionIndex: state.questionIndex + 1,
// // //           selectedAnswerIndex: -1,
// // //         ),
// // //       );
// // //       startTimer();
// // //     }
// // //   }

// // //   @override
// // //   Future<void> close() {
// // //     _isClosed = true;
// // //     _timer?.cancel();
// // //     return super.close();
// // //   }
// // // }
// // import 'dart:async';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:quiz_app/core/resources/routes_manager.dart';
// // import 'package:quiz_app/core/resources/strings_values.dart';
// // import 'quiz_state.dart';
// // import 'package:quiz_app/core/resources/const_values.dart';

// // class QuizCubit extends Cubit<QuizState> {
// //   QuizCubit() : super(const QuizState());

// //   Timer? _timer;
// //   static const int maxSeconds = 30;
// //   bool _isClosed = false;

// //   void initQuiz() {
// //     if (_isClosed) return;
// //     emit(state.copyWith(totalQuestions: ConstValue.questionList.length));
// //     startTimer();
// //   }

// //   void startTimer() {
// //     if (_isClosed) return;
// //     _timer?.cancel();
// //     emit(state.copyWith(seconds: maxSeconds));

// //     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
// //       if (_isClosed) {
// //         timer.cancel();
// //         return;
// //       }

// //       final newSeconds = state.seconds - 1;
// //       if (newSeconds <= 0) {
// //         timer.cancel();
// //         goToNextQuestionInternal();
// //       } else {
// //         emit(state.copyWith(seconds: newSeconds));
// //       }
// //     });
// //   }

// //   void selectAnswer(int index) {
// //     if (_isClosed) return;

// //     final List<int> updatedAnswers = List<int>.from(state.answers);
// //     if (state.questionIndex == updatedAnswers.length) {
// //       updatedAnswers.add(index);
// //     } else {
// //       updatedAnswers[state.questionIndex] = index;
// //     }
// //     emit(state.copyWith(selectedAnswerIndex: index, answers: updatedAnswers));
// //   }

// //   void goToNextQuestion(
// //     BuildContext context,
// //     String name,
// //     List<int> listCorrectAnswer,
// //   ) {
// //     if (_isClosed) return;

// //     _timer?.cancel();

// //     if (state.questionIndex < ConstValue.questionList.length - 1) {
// //       emit(
// //         state.copyWith(
// //           questionIndex: state.questionIndex + 1,
// //           selectedAnswerIndex: -1,
// //         ),
// //       );
// //       startTimer();
// //     } else {
// //       Navigator.pushReplacementNamed(
// //         context,
// //         RoutesName.kAnswerScreen,
// //         arguments: {
// //           StringsValues.kName: name,
// //           StringsValues.kListCorrectAnswer: listCorrectAnswer,
// //         },
// //       );
// //     }
// //   }

// //   void goToNextQuestionInternal() {
// //     if (_isClosed) return;

// //     if (state.questionIndex < ConstValue.questionList.length - 1) {
// //       emit(
// //         state.copyWith(
// //           questionIndex: state.questionIndex + 1,
// //           selectedAnswerIndex: -1,
// //         ),
// //       );
// //       startTimer();
// //     }
// //   }

// //   @override
// //   Future<void> close() {
// //     _isClosed = true;
// //     _timer?.cancel();
// //     return super.close();
// //   }
// // }
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:quiz_app/core/resources/routes_manager.dart';
// import 'package:quiz_app/core/resources/strings_values.dart';
// import 'quiz_state.dart';
// import 'package:quiz_app/core/resources/const_values.dart';

// class QuizCubit extends Cubit<QuizState> {
//   QuizCubit() : super(const QuizState());

//   Timer? _timer;
//   static const int maxSeconds = 30;
//   bool _isClosed = false;

//   void initQuiz() {
//     if (_isClosed) return;
//     emit(state.copyWith(totalQuestions: ConstValue.questionList.length));
//     startTimer();
//   }

//   void startTimer() {
//     if (_isClosed) return;
//     _timer?.cancel();
//     emit(state.copyWith(seconds: maxSeconds));

//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_isClosed) {
//         timer.cancel();
//         return;
//       }

//       final newSeconds = state.seconds - 1;
//       if (newSeconds <= 0) {
//         timer.cancel();
//         goToNextQuestionAuto();
//       } else {
//         emit(state.copyWith(seconds: newSeconds));
//       }
//     });
//   }

//   void selectAnswer(int index) {
//     if (_isClosed) return;

//     final List<int> updatedAnswers = List<int>.from(state.answers);
//     if (state.questionIndex == updatedAnswers.length) {
//       updatedAnswers.add(index);
//     } else {
//       updatedAnswers[state.questionIndex] = index;
//     }
//     emit(state.copyWith(selectedAnswerIndex: index, answers: updatedAnswers));
//   }

//   void goToNextQuestion(BuildContext context, String name) {
//     if (_isClosed) return;

//     _timer?.cancel();

//     if (state.questionIndex < ConstValue.questionList.length - 1) {
//       emit(
//         state.copyWith(
//           questionIndex: state.questionIndex + 1,
//           selectedAnswerIndex: -1,
//         ),
//       );
//       startTimer();
//     } else {
//       Navigator.pushReplacementNamed(
//         context,
//         RoutesName.kAnswerScreen,
//         arguments: {
//           StringsValues.kName: name,
//           StringsValues.kListCorrectAnswer:
//               state.answers, // ✅ نرسل إجابات المستخدم
//         },
//       );
//     }
//   }

//   void goToNextQuestionAuto() {
//     if (_isClosed) return;

//     if (state.questionIndex < ConstValue.questionList.length - 1) {
//       emit(
//         state.copyWith(
//           questionIndex: state.questionIndex + 1,
//           selectedAnswerIndex: -1,
//         ),
//       );
//       startTimer();
//     }
//   }

//   @override
//   Future<void> close() {
//     _isClosed = true;
//     _timer?.cancel();
//     return super.close();
//   }
// }
// lib/view/quiz/cubit/quiz_cubit/quiz_cubit.dart

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/core/resources/routes_manager.dart';
import 'package:quiz_app/core/resources/strings_values.dart';
import 'quiz_state.dart';
import 'package:quiz_app/core/resources/const_values.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(const QuizState());

  Timer? _timer;
  static const int maxSeconds = 30;
  bool _isClosed = false;

  /// استدعى هذه الدالة مرة واحدة عند فتح الشاشة لبدء الكويز والمؤقت
  void initQuiz() {
    if (_isClosed) return;
    emit(state.copyWith(totalQuestions: ConstValue.questionList.length));
    startTimer();
  }

  void startTimer() {
    if (_isClosed) return;
    _timer?.cancel();
    emit(state.copyWith(seconds: maxSeconds));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_isClosed) {
        timer.cancel();
        return;
      }

      final newSeconds = state.seconds - 1;
      if (newSeconds <= 0) {
        timer.cancel();
        _goToNextQuestionAuto(); // انتقل تلقائيًا عند انتهاء الوقت
      } else {
        emit(state.copyWith(seconds: newSeconds));
      }
    });
  }

  /// يحدّث إجابة المستخدم على السؤال الحالي
  void selectAnswer(int index) {
    if (_isClosed) return;

    final List<int> updatedAnswers = List<int>.from(state.answers);
    if (state.questionIndex == updatedAnswers.length) {
      updatedAnswers.add(index);
    } else {
      updatedAnswers[state.questionIndex] = index;
    }

    emit(state.copyWith(selectedAnswerIndex: index, answers: updatedAnswers));
  }

  /// يستدعى عند الضغط على زر Next من الواجهة
  /// يستخدم state.answers لتمرير الإجابات لشاشة النتائج
  void goToNextQuestion(BuildContext context, {String? userName}) {
    if (_isClosed) return;

    _timer?.cancel();

    if (state.questionIndex < ConstValue.questionList.length - 1) {
      emit(
        state.copyWith(
          questionIndex: state.questionIndex + 1,
          selectedAnswerIndex: -1,
        ),
      );
      startTimer();
    } else {
      Navigator.pushReplacementNamed(
        context,
        RoutesName.kAnswerScreen,
        arguments: {
          StringsValues.kName: userName ?? "User",
          StringsValues.kListCorrectAnswer: state.answers,
        },
      );
    }
  }

  /// انتقل للسؤال التالي بدون navigation — مخصّصة للانتقال التلقائي عند انتهاء الوقت
  void _goToNextQuestionAuto() {
    if (_isClosed) return;

    if (state.questionIndex < ConstValue.questionList.length - 1) {
      emit(
        state.copyWith(
          questionIndex: state.questionIndex + 1,
          selectedAnswerIndex: -1,
        ),
      );
      startTimer();
    } else {
      // اذا أردت تنفيذ navigation عند انتهاء وقت السؤال الأخير تلقائياً،
      // يمكنك حفظ علم هنا ثم الاندماج مع UI للاستجابة؛ حالياً نكتفي بالتوقف.
    }
  }

  @override
  Future<void> close() {
    _isClosed = true;
    _timer?.cancel();
    return super.close();
  }
}
