import 'package:cherry/bindings/chat_binding.dart';
import 'package:get/get.dart';

import '../bindings/address_binding.dart';
import '../bindings/auth_binding.dart';
import '../bindings/bill_binding.dart';
import '../bindings/cart_binding.dart';
import '../bindings/categories_binding.dart';
import '../bindings/home_binding.dart';
import '../bindings/order_binding.dart';
import '../bindings/order_details_binding.dart';
import '../bindings/party_binding.dart';
import '../bindings/product_binding.dart';
import '../bindings/splash_binding.dart';
import '../bindings/transaction_binding.dart';
import '../modules/address/add_address_view.dart';
import '../modules/address/address_view.dart';
import '../modules/auth/account_update.dart';
import '../modules/auth/change_password.dart';
import '../modules/auth/create_password_view.dart';
import '../modules/auth/otp_view.dart';
import '../modules/auth/signin_view.dart';
import '../modules/bill/bill_view.dart';
import '../modules/bill_comment/add_comment_view.dart';
import '../modules/broker/party/party_bill_view.dart';
import '../modules/broker/party/party_list_view.dart';
import '../modules/cart/cart_view.dart';
import '../modules/category/categories_view.dart';
import '../modules/chat/chat_view.dart';
import '../modules/orders/broker_order/broker_order_view.dart';
import '../modules/orders/order_details_view.dart';
import '../modules/orders/party_order/order_view.dart';
import '../modules/party/home_view.dart';
import '../modules/products/product_view.dart';
import '../modules/splash/splash_view.dart';
import '../modules/transaction/transaction_view.dart';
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
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.bill,
      page: () => BillView(),
      binding: BillBinding(),
    ),
    GetPage(
      name: AppRoutes.partyBillView,
      page: () => PartyBillView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.parties,
      page: () => PartyListView(),
      binding: PartyBinding(),
    ),
    GetPage(
      name: AppRoutes.products,
      page: () => ProductView(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: AppRoutes.cart,
      page: () => CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: AppRoutes.transaction,
      page: () => TransactionView(),
      binding: TransactionBinding(),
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
    GetPage(
      name: AppRoutes.addComment,
      page: () => AddCommentView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.orders,
      page: () => OrderView(),
      binding: OrderBinding(),
    ),
    GetPage(
      name: AppRoutes.orderDetails,
      page: () => OrderDetailsView(),
      binding: OrderDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.addAddress,
      page: () => AddAddressView(),
      binding: AddressBinding(),
    ),
    GetPage(
      name: AppRoutes.addresses,
      page: () => AddressView(),
      binding: AddressBinding(),
    ),
    GetPage(
      name: AppRoutes.brokerOrdersView,
      page: () => BrokerOrderView(),
      binding: OrderBinding(),
    ),
    GetPage(
      name: AppRoutes.chat,
      page: () => ChatView(),
      binding: ChatBinding(),
    ),
    GetPage(
      name: AppRoutes.categories,
      page: () => CategoriesView(),
      binding: CategoriesBinding(),
    ),
  ];
}
