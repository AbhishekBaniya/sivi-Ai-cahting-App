import 'package:get/get.dart';
import 'package:mini_chat/features/presentation/pages/auths/login_screen.dart';
import 'package:mini_chat/features/presentation/pages/auths/registration_screen.dart';
import 'package:mini_chat/features/presentation/pages/chats/chats_screen.dart';

import '../bindings/app_binding.dart';
import '../pages/dashbaord/dashboard_screen.dart';
import '../pages/portfolio_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final List<GetPage> pages = [
    GetPage(
      title: AppRoutes.home,
      name: AppRoutes.home,
      page: () => PortfolioScreen(),
      binding: AppBindings(),
      preventDuplicates: true,
      popGesture: true,
      maintainState: true,
    ),
    GetPage(
      title: AppRoutes.chatScreen,
      name: AppRoutes.chatScreen,
      page: () => ChatsScreen(),
      binding: AppBindings(),
      preventDuplicates: true,
      popGesture: true,
      maintainState: true,
    ),
    GetPage(
      title: AppRoutes.login,
      name: AppRoutes.login,
      page: () => LoginScreen(),
      binding: AppBindings(),
      preventDuplicates: true,
      popGesture: true,
      maintainState: true,
    ),
    GetPage(
      title: AppRoutes.registration,
      name: AppRoutes.registration,
      page: () => RegistrationScreen(),
      binding: AppBindings(),
      preventDuplicates: true,
      popGesture: true,
      maintainState: true,
    ),
    GetPage(
      title: AppRoutes.dashBoard,
      name: AppRoutes.dashBoard,
      page: () => DashboardScreen(),
      binding: AppBindings(),
      preventDuplicates: true,
      popGesture: true,
      maintainState: true,
    ),
  ];

  ///Future Implementation
  //static final unknownRoute = GetPage(name: AppRoutes.unknown, page: () => NotFoundPage());
}

///auth_middleware.dart
/*class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    bool isAuthenticated = false; // Add your logic here
    return !isAuthenticated ? RouteSettings(name: route*/ /*AppRoutes.login*/ /*) : null;
  }
}*/
