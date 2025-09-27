import 'package:flutter/material.dart';
import 'package:quiz_app/core/resources/assets_values_manager.dart';
import 'package:quiz_app/core/resources/height_manger.dart';
import 'package:quiz_app/core/resources/padding_values_manager.dart';
import 'package:quiz_app/core/resources/routes_manager.dart';
import 'package:quiz_app/core/resources/strings_values.dart';
import 'package:quiz_app/models/user_model.dart';
import 'package:quiz_app/view/login/widgets/custom_text.dart';
import 'package:quiz_app/view/login/widgets/custom_text_form_field_name_login_screen.dart';
import 'package:uuid/uuid.dart';
import '../../../core/widgets/custom_material_button.dart';
import '../widgets/custom_logo_login_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late GlobalKey<FormState> formKeyName;
  late TextEditingController name;
  bool buttonIsActive = false;

  @override
  void initState() {
    super.initState();
    formKeyName = GlobalKey<FormState>();
    name = TextEditingController();

    name.addListener(() {
      final isValid = name.text.trim().length > 4;
      if (isValid != buttonIsActive) {
        setState(() {
          buttonIsActive = isValid;
        });
      }
    });
  }

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingValuesManagers.p24,
        ),
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsValuesManager.kLoginScreenImage),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const CustomLogoLoginScreen(),
              Column(
                children: [
                  const CustomText(),
                  const SizedBox(height: HeightValuesManager.h10),
                  CustomTextFormFieldNameLoginScreen(
                    keyForm: formKeyName,
                    controllerName: name,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Name cannot be empty";
                      } else if (value.length < 4) {
                        return "Name must be more than 4 characters";
                      }
                      return null;
                    },
                    onChanged: (value) {
                      // لا تحتاج هنا أي شيء لأننا نستخدم listener
                    },
                  ),
                ],
              ),
              CustomStartButtonLoginScreen(
                text: StringsValues.kStart,
                isActive: buttonIsActive,
                onPressed: buttonIsActive
                    ? () {
                        Navigator.pushNamed(
                          context,
                          RoutesName.kQuizScreen,
                          //(route) => false,
                          arguments: UserModel(
                            id: Uuid().v4(),
                            name: name.text.trim(),
                          ),
                        );
                      }
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
