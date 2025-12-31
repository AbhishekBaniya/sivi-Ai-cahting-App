import 'package:mini_chat/features/presentation/widgets/app_parent_widget.dart';
import 'package:mini_chat/features/presentation/widgets/app_text_widget.dart';

import '../../../../config/res/dims.dart';
import '../../../../core/utils/imports_utils.dart';
import '../../controller/auth/login_controller.dart';
import '../../widgets/extension_sizedbox_widget.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final loginController = Get.put(LoginController());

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
                    text: 'SignIn',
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
              controller: loginController.userEmail.value,
              //onChanged: (v) => controller.onChanged(v),
              style: TextStyle(color: Colors.black),
              decoration: const InputDecoration(
                hintText: 'User Email',
                border: OutlineInputBorder(),
              ),
            ),
            10.heightBox,
            TextField(
              controller: loginController.userPass.value,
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
            Container(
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
                    text: 'SignIn',
                    style: TextStyle(
                      fontSize: Dim.doubleTen * Dim.doubleTwo,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            8.heightBox,
            GestureDetector(
              onTap: () => loginController.signUp(),
              child: AppRichTextWidget().buildRichText(
                text1: 'Dont have an account? ',
                text2: 'SignUp',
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
