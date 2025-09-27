import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/view/quiz/cubit/quiz_cubit/quiz_cubit.dart';

import 'package:quiz_app/view/quiz/widgets/quiz_screen_body.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => QuizCubit()..initQuiz(),
      child: QuizScreenBody(),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:quiz_app/constants/strings_values.dart';
// import 'package:quiz_app/constants/styles_manager.dart';
// import 'package:quiz_app/constants/values_manager.dart';
