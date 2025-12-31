import 'package:mini_chat/features/presentation/app_routes/app_navigators.dart';
import 'package:mini_chat/features/presentation/app_routes/app_routes.dart';

import '../../../../core/utils/app_logger.dart';
import '../../../../core/utils/imports_utils.dart';

class LoginController extends GetxController {
  var userEmail = TextEditingController().obs;
  var userPass = TextEditingController().obs;

  @override
  void onInit() {
    super.onInit();
    Logger().info("LoginController OnInit() Called");
  }

  @override
  void onReady() {
    super.onReady();
    Logger().info("LoginController onReady() Called");
  }

  @override
  void onClose() {
    super.onClose();
    Logger().info("LoginController onClose() Called");
  }

  String getFirstLetter(String text) {
    final trimmed = text.trimLeft();
    if (trimmed.isEmpty) return '?';
    return trimmed[0].toUpperCase();
  }

  void signIn() {}

  void signUp() {
    AppNavigator().navigateTo(AppRoutes.registration);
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
