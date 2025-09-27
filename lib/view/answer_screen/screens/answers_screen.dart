// import 'package:flutter/material.dart';

// import 'package:quiz_app/controller/answer/answer_screen_controller.dart';
// import 'package:quiz_app/core/resources/color_manager.dart';
// import 'package:quiz_app/core/resources/const_values.dart';

// import 'package:quiz_app/core/resources/height_manger.dart';

// import 'package:quiz_app/core/resources/padding_values_manager.dart';
// import 'package:quiz_app/core/resources/strings_values.dart';

// import 'package:quiz_app/view/answer_screen/widgets/custom_question_number_answer_screen.dart';
// import 'package:quiz_app/view/answer_screen/widgets/custom_status_answer_answers_screen.dart';

// import '../widgets/custom_information_student.dart';

// class AnswerScreen extends StatefulWidget {
//   const AnswerScreen({super.key});

//   @override
//   State<AnswerScreen> createState() => _AnswerScreenState();
// }

// class _AnswerScreenState extends State<AnswerScreen> {
//   // late AnswerScreenController controller;
//   @override
//   void initState() {
//     super.initState();
//     // controller = AnswerScreenController();

//     // جلب بيانات الطالب من arguments
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final studentAnswers = ModalRoute.of(context)!.settings.arguments as Map;
//       // controller.getStudentAnswers(studentAnswers);
//       setState(() {}); // للتحديث بعد جلب البيانات
//     });
//   }
//   // @override
//   //   void dispose() {
//   //     controller  ; // إذا كان موجود داخل Controller
//   //     super.dispose();
//   //   }

//   // @override
//   // void initState() {
//   //   // TODO: implement initState
//   //   super.initState();
//   //   controller = AnswerScreenController();
//   // }

//   @override
//   Widget build(BuildContext context) {
//     //Map studentAnswers = ModalRoute.of(context)!.settings.arguments as Map;
//     // controller.getStudentAnswers(studentAnswers);
//     return Scaffold(
//       backgroundColor: ColorManager.kPrimaryColor,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               CustomInformationStudent(
//                 name: "ecfw",
//                 grade: "vewfw",
//                 // name: controller.studentAnswers[StringsValues.kName],
//                 // grade:
//                 //     "Grade :      ${controller.getCountCorrectAnswer()}     /       ${controller.answers.length}",
//               ),
//               const SizedBox(height: HeightValuesManager.h20),
//               ListView.separated(
//                 physics: const NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 itemBuilder: (context, index) => Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: PaddingValuesManagers.p16,
//                   ),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CustomQuestionNumberAnswerScreen(
//                         order: index + 1,
//                         // isCorrect: controller.answers[index],
//                         isCorrect: true,
//                       ),
//                       CustomStatusAnswerAnswersScreen(
//                         question: ConstValue.questionList[index].question,
//                         answer: "jh",
//                         //     controller.studentAnswers[StringsValues
//                         //             .kListCorrectAnswer][index] ==
//                         //         -1
//                         //     ? "user not choose"
//                         //     : ConstValue
//                         //           .questionList[index]
//                         //           .listAnswers[controller
//                         //           .studentAnswers[StringsValues
//                         //           .kListCorrectAnswer][index]],
//                         correctAnswer: "true",
//                         // correctAnswer: ConstValue
//                         //     .questionList[index]
//                         //     .listAnswers[ConstValue
//                         //         .questionList[index]
//                         //         .correctAnswer]
//                         //     .toString(),
//                         // isCorrect: controller.answers[index],
//                         isCorrect: true,
//                       ),
//                     ],
//                   ),
//                 ),
//                 separatorBuilder: (context, index) =>
//                     const SizedBox(height: HeightValuesManager.h20),
//                 // itemCount: controller
//                 itemCount: 3,

//                 // .studentAnswers[StringsValues.kListCorrectAnswer]
//                 // .length,
//               ),
//               const SizedBox(height: HeightValuesManager.h20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/core/resources/color_manager.dart';
import 'package:quiz_app/core/resources/const_values.dart';
import 'package:quiz_app/core/resources/font_managers.dart';
import 'package:quiz_app/core/resources/height_manger.dart';
import 'package:quiz_app/core/resources/padding_values_manager.dart';
import 'package:quiz_app/core/resources/strings_values.dart';
import 'package:quiz_app/view/answer_screen/widgets/custom_question_number_answer_screen.dart';
import 'package:quiz_app/view/answer_screen/widgets/custom_status_answer_answers_screen.dart';
import 'package:quiz_app/view/answer_screen/widgets/custom_information_student.dart';

class AnswerScreen extends StatelessWidget {
  const AnswerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // استقبال البيانات من QuizCubit
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final String userName = args[StringsValues.kName] ?? "User";
    final List<int> studentAnswers = List<int>.from(
      args[StringsValues.kListCorrectAnswer] ?? [],
    );

    // حساب الإجابات الصحيحة
    List<bool> answersCorrectness = [];
    for (int i = 0; i < ConstValue.questionList.length; i++) {
      if (i < studentAnswers.length) {
        answersCorrectness.add(
          studentAnswers[i] == ConstValue.questionList[i].correctAnswer,
        );
      } else {
        answersCorrectness.add(false);
      }
    }

    int correctCount = answersCorrectness
        .where((isCorrect) => isCorrect)
        .length;

    return Scaffold(
      backgroundColor: ColorManager.kPrimaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomInformationStudent(
                name: userName,
                grade:
                    "Grade : $correctCount / ${ConstValue.questionList.length}",
              ),
              const SizedBox(height: HeightValuesManager.h20),
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: ConstValue.questionList.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: HeightValuesManager.h20),
                itemBuilder: (context, index) {
                  final question = ConstValue.questionList[index];
                  final studentAnswerIndex = index < studentAnswers.length
                      ? studentAnswers[index]
                      : -1;

                  final bool isCorrect = answersCorrectness[index] == true
                      ? true
                      : false;

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: PaddingValuesManagers.p16,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomQuestionNumberAnswerScreen(
                          order: index + 1,
                          isCorrect: isCorrect,
                        ),
                        CustomStatusAnswerAnswersScreen(
                          question: question.question,
                          answer: studentAnswerIndex == -1
                              ? "No answer"
                              : question.listAnswers[studentAnswerIndex],
                          correctAnswer:
                              question.listAnswers[question.correctAnswer],
                          isCorrect: isCorrect,
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: HeightValuesManager.h20),
            ],
          ),
        ),
      ),
    );
  }
}
