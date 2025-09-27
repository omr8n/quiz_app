// import 'package:flutter/material.dart';
// import 'package:multiple_stream_builder/multiple_stream_builder.dart';
// import 'package:quiz_app/core/resources/const_values.dart';
// import 'package:quiz_app/core/resources/height_manger.dart';
// import 'package:quiz_app/view/quiz/widgets/custom_item_radio_quiz_screen.dart';

// class CustomListViewOptionsQuizScreen extends StatelessWidget {
//   const CustomListViewOptionsQuizScreen({
//     super.key,
//     required this.outputDataGroupValueRadio,
//     required this.onTap,
//     required this.outPutStreamQuestion,
//   });

//   final Stream<int> outputDataGroupValueRadio;
//   final Stream<int> outPutStreamQuestion;
//   final void Function(int indexValue) onTap;

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder2<int, int>(
//       streams: StreamTuple2(outPutStreamQuestion, outputDataGroupValueRadio),
//       builder: (context, snapshots) => ListView.separated(
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           itemBuilder: (context, index) => CustomItemRadioQuizScreen(
//                 onTap: () {
//                   onTap(index);
//                 },
//                 isSelected: snapshots.snapshot2.data == null
//                     ? false
//                     : snapshots.snapshot2.data == index
//                         ? true
//                         : false,
//                 option: ConstValue
//                     .questionList[snapshots.snapshot1.data == null
//                         ? 0
//                         : snapshots.snapshot1.data!]
//                     .listAnswers[index],
//               ),
//           separatorBuilder: (context, index) => const SizedBox(
//                 height: HeightValuesManager.h25,
//               ),
//           itemCount: ConstValue
//               .questionList[snapshots.snapshot1.data == null
//                   ? 0
//                   : snapshots.snapshot1.data!]
//               .listAnswers
//               .length),
//     );
//   }
// }
// // i=-1
// // 0 1 2 3
import 'package:flutter/material.dart';
import 'package:quiz_app/view/quiz/widgets/item_radio_quiz_screen.dart';

class ListViewOptionsQuizScreen extends StatelessWidget {
  const ListViewOptionsQuizScreen({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<String> options;
  final int selectedIndex;
  final void Function(int indexValue) onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => ItemRadioQuizScreen(
        onTap: () => onTap(index),
        isSelected: selectedIndex == index,
        option: options[index],
      ),
      separatorBuilder: (context, index) => const SizedBox(height: 20),
      itemCount: options.length,
    );
  }
}
