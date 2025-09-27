// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:quiz_app/view/quiz/cubit/quiz_cubit/quiz_cubit.dart';
// import 'package:quiz_app/view/quiz/cubit/quiz_cubit/quiz_state.dart';
// import 'package:quiz_app/core/resources/color_manager.dart';
// import 'package:quiz_app/core/resources/const_values.dart';
// import 'package:quiz_app/core/resources/routes_manager.dart';
// import 'package:quiz_app/core/resources/strings_values.dart';
// import 'package:quiz_app/core/widgets/custom_material_button.dart';
// import 'package:quiz_app/view/quiz/widgets/custom_app_bar_quiz_screen.dart';
// import 'package:quiz_app/view/quiz/widgets/custom_circle_percent_indictor_quiz_screen.dart';
// import 'package:quiz_app/view/quiz/widgets/list_view_options_quiz_screen.dart';
// import 'package:quiz_app/view/quiz/widgets/custom_question_title_quiz_screen.dart';

// class QuizScreenBody extends StatefulWidget {
//   const QuizScreenBody({super.key});

//   @override
//   State<QuizScreenBody> createState() => _QuizScreenBodyState();
// }

// class _QuizScreenBodyState extends State<QuizScreenBody> {
//   late QuizCubit cubit;

//   @override
//   void initState() {
//     super.initState();
//     cubit = context
//         .read<QuizCubit>(); // استخدام الـ Cubit الموجود في BlocProvider
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<QuizCubit, QuizState>(
//       builder: (context, state) {
//         final question = ConstValue.questionList[state.questionIndex];

//         return Scaffold(
//           appBar: CustomAppBarQuizScreen(
//             text: "${state.questionIndex + 1}/${state.totalQuestions}",
//             onTap: () => Navigator.pop(context),
//           ),
//           body: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24),
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   const SizedBox(height: 88),
//                   Stack(
//                     clipBehavior: Clip.none,
//                     children: [
//                       CustomQuestionTitleQuizScreen(
//                         question: question.question,
//                       ),
//                       Positioned(
//                         top: -29,
//                         right: 0,
//                         left: 0,
//                         child: CustomCirclePercentIndicatorQuizScreen(
//                           seconds: state.seconds,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 70),
//                   ListViewOptionsQuizScreen(
//                     options: question.listAnswers,
//                     selectedIndex: state.selectedAnswerIndex,
//                     onTap: cubit.selectAnswer,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           backgroundColor: ColorManager.kLightWhite,
//           bottomNavigationBar: Padding(
//             padding: const EdgeInsets.all(24),
//             child: CustomStartButtonLoginScreen(
//               text: StringsValues.kNext,
//               onPressed: () {
//                 if (state.selectedAnswerIndex != -1) {
//                   cubit.goToNextQuestion(context);
//                 }

//                 // if (_isClosed) return; // لا نفعل شيء إذا كان مغلقًا

//                 // _timer?.cancel();
//                 // if (state.questionIndex < ConstValue.questionList.length - 1) {
//                 //   emit(
//                 //     state.copyWith(
//                 //       questionIndex: state.questionIndex + 1,
//                 //       selectedAnswerIndex: -1,
//                 //     ),
//                 //   );
//                 //   startTimer();
//                 // } else {
//                 //   Navigator.pushReplacementNamed(
//                 //     context,
//                 //     RoutesName.kAnswerScreen,
//                 //     arguments: {
//                 //       StringsValues.kName: _name,
//                 //       StringsValues.kListCorrectAnswer: listCorrectAnswer,
//                 //     },
//                 //   );
//                 //   // TODO: Add navigation
//                 // }
//               },

//               isActive: state.selectedAnswerIndex != -1,
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
// lib/view/quiz/quiz_screen_body.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/view/quiz/cubit/quiz_cubit/quiz_cubit.dart';
import 'package:quiz_app/view/quiz/cubit/quiz_cubit/quiz_state.dart';
import 'package:quiz_app/core/resources/color_manager.dart';
import 'package:quiz_app/core/resources/const_values.dart';
import 'package:quiz_app/core/resources/strings_values.dart';
import 'package:quiz_app/core/widgets/custom_material_button.dart';
import 'package:quiz_app/view/quiz/widgets/custom_app_bar_quiz_screen.dart';
import 'package:quiz_app/view/quiz/widgets/custom_circle_percent_indictor_quiz_screen.dart';
import 'package:quiz_app/view/quiz/widgets/list_view_options_quiz_screen.dart';
import 'package:quiz_app/view/quiz/widgets/custom_question_title_quiz_screen.dart';

class QuizScreenBody extends StatefulWidget {
  const QuizScreenBody({super.key});

  @override
  State<QuizScreenBody> createState() => _QuizScreenBodyState();
}

class _QuizScreenBodyState extends State<QuizScreenBody> {
  late QuizCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<QuizCubit>();
    cubit.initQuiz(); // مهم: شغّل الكويز والمؤقت
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        final question = ConstValue.questionList[state.questionIndex];

        return Scaffold(
          appBar: CustomAppBarQuizScreen(
            text: "${state.questionIndex + 1}/${state.totalQuestions}",
            onTap: () => Navigator.pop(context),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 88),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CustomQuestionTitleQuizScreen(
                        question: question.question,
                      ),
                      Positioned(
                        top: -29,
                        right: 0,
                        left: 0,
                        child: CustomCirclePercentIndicatorQuizScreen(
                          seconds: state.seconds,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 70),
                  ListViewOptionsQuizScreen(
                    options: question.listAnswers,
                    selectedIndex: state.selectedAnswerIndex,
                    onTap: cubit.selectAnswer,
                  ),
                ],
              ),
            ),
          ),
          backgroundColor: ColorManager.kLightWhite,
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(24),
            child: CustomStartButtonLoginScreen(
              text: StringsValues.kNext,
              onPressed: () {
                // فقط استدعاء Cubit — لا منطق في الواجهة
                if (state.selectedAnswerIndex != -1) {
                  cubit.goToNextQuestion(context);
                }
              },
              isActive: state.selectedAnswerIndex != -1,
            ),
          ),
        );
      },
    );
  }
}
