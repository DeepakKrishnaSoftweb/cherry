import 'package:get/get.dart';

import '../bindings/auth_binding.dart';
import '../bindings/splash_binding.dart';
import '../modules/auth/account_update.dart';
import '../modules/auth/change_password.dart';
import '../modules/auth/create_password_view.dart';
import '../modules/auth/otp_view.dart';
import '../modules/auth/signin_view.dart';
import '../modules/broker/party/party_list_view.dart';
import '../modules/broker/party/party_transaction_view.dart';
import '../modules/party/bill/bill_view.dart';
import '../modules/party/dashboard/comment/add_comment_view.dart';
import '../modules/party/dashboard/dashboard_view.dart';
import '../modules/splash/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = AppRoutes.splash;
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.signIn,
      page: () => SignInView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.verifyOTP,
      page: () => OtpView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.createPassword,
      page: () => CreatePasswordView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.addComment,
      page: () => AddCommentView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.bill,
      page: () => BillView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.parties,
      page: () => PartyListView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.partyTransaction,
      page: () => PartyTransactionView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.changePassword,
      page: () => ChangePasswordView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.accountUpdate,
      page: () => AccountUpdateView(),
      binding: AuthBinding(),
    ),
  ];
}
