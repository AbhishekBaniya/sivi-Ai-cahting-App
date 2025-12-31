import 'package:mini_chat/features/presentation/app_routes/app_routes.dart';

import '../../../../core/utils/app_logger.dart';
import '../../../../core/utils/imports_utils.dart';
import '../../app_routes/app_navigators.dart';

class RegistrationController extends GetxController {
  var userName = TextEditingController().obs;
  var userEmail = TextEditingController().obs;
  var userPass = TextEditingController().obs;

  @override
  void onInit() {
    super.onInit();
    Logger().info("RegistrationController OnInit() Called");
  }

  @override
  void onReady() {
    super.onReady();
    Logger().info("RegistrationController onReady() Called");
  }

  @override
  void onClose() {
    super.onClose();
    Logger().info("RegistrationController onClose() Called");
  }

  void signUp() {
    AppNavigator().navigateToAndReplace(
      AppRoutes.dashBoard,
      arguments: {'name': userName.value.text, 'email': userEmail.value.text},
    );
  }

  String getFirstLetter(String text) {
    final trimmed = text.trimLeft();
    if (trimmed.isEmpty) return '?';
    return trimmed[0].toUpperCase();
  }

  /*void addUser({required String fullName}) {
    AppNavigator().goBack(isBack: true);

    portfolio.value = PortfolioEntity(
      comments: [
        ...?portfolio.value?.comments,
        CommentsEntity(userEntity: UserEntity(fullName: fullName)),
      ],
    );

    Get.snackbar(
      'User added',
      'User added successfully',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 2),
    );
  }

  void openInputDialog() {
    Get.dialog(AnimatedInputDialog(), barrierDismissible: true);
  }*/
}
