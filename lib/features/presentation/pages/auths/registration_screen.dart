import 'package:mini_chat/features/presentation/app_routes/app_navigators.dart';

import '../../../../config/res/dims.dart';
import '../../../../core/utils/imports_utils.dart';
import '../../controller/auth/registration_controller.dart';
import '../../widgets/app_parent_widget.dart';
import '../../widgets/app_text_widget.dart';
import '../../widgets/extension_sizedbox_widget.dart';

class RegistrationScreen extends StatelessWidget {
  RegistrationScreen({super.key});

  final registrationController = Get.put(RegistrationController());

  @override
  Widget build(BuildContext context) {
    return AppParentWidget(
      bottomNavigationBar: SizedBox.shrink(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Align(
              alignment: Alignment.centerLeft,
              child: AppRichTextWidget().buildComplexRichText(
                textSpans: [
                  TextSpan(
                    text: 'SignUp',
                    style: TextStyle(
                      fontSize: Dim.doubleTen * Dim.doubleTwo,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            30.heightBox,

            TextField(
              controller: registrationController.userName.value,
              //onChanged: (v) => controller.onChanged(v),
              style: TextStyle(color: Colors.black),
              decoration: const InputDecoration(
                hintText: 'User Name',
                border: OutlineInputBorder(),
              ),
            ),
            10.heightBox,
            TextField(
              controller: registrationController.userEmail.value,
              //onChanged: (v) => controller.onChanged(v),
              style: TextStyle(color: Colors.black),
              decoration: const InputDecoration(
                hintText: 'User Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
            10.heightBox,
            TextField(
              controller: registrationController.userPass.value,
              //onChanged: (v) => controller.onChanged(v),
              style: TextStyle(color: Colors.black),
              decoration: const InputDecoration(
                hintText: 'User Password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
            30.heightBox,
            GestureDetector(
              onTap: () => registrationController.signUp(),
              child: Container(
                height: 44,
                width: 120,
                padding: const EdgeInsets.all(8.0),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: AppRichTextWidget().buildComplexRichText(
                  textSpans: [
                    TextSpan(
                      text: 'SignUp',
                      style: TextStyle(
                        fontSize: Dim.doubleTen * Dim.doubleTwo,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            8.heightBox,
            GestureDetector(
              onTap: () => AppNavigator().goBack(isBack: true),
              child: AppRichTextWidget().buildRichText(
                text1: 'Already have an account? ',
                text2: 'SignIn',
                style1: TextStyle(
                  fontWeight: FontWeight.w400,
                  color: Colors.black38,
                  fontSize: 12,
                ),
                style2: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.blue,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
