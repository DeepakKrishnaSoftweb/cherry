/// This class contains static constants representing various API endpoints used in the application.
/// Each constant represents a specific API endpoint URL or path.
abstract final class ApiEndPoint {
  ApiEndPoint._();

  /// Request OTP
  static const String requestOtp = 'request-otp';

  /// Verify OTP
  static const String verifyOtp = 'verify-otp';

  /// Set Password
  static const String setPassword = 'setpassword';

  /// Change Password
  static const String changePassword = 'change-password';

  /// Account Update
  static const String profileUpdate = 'profile-update';

  /// Bill List
  static const String billList = 'bill-list';

  /// Party List
  static const String partyList = 'party-list';

  /// Bill by id
  static String billById(String billId) => 'bill-view/$billId';

  /// Bills by party id
  static String billsByPartyId(String partyId) => 'party-bill-list/$partyId';

  /// Transaction
  static String transaction(String billId) => 'payment-list/$billId';

  /// Products
  static const String products = 'product-list';

  /// Products By SubcategoryId
  static String productsByCategoryId(String categoryId, String subCategoryId) =>
      'product-list?category_id=$categoryId&subcategory_id=$subCategoryId';

  /// Products By categoryId
  static String productsById(String categoryId) =>
      'product-list?category_id=$categoryId';

  /// Broker Products By SubcategoryId & Party Id
  static String productsByPartyCategoryId(String partyId,String categoryId, String subCategoryId) =>
      'product-list?party_id=$partyId&category_id=$categoryId&subcategory_id=$subCategoryId';

  /// Broker Products By categoryId & Party Id
  static String productsByPartyId(String partyId,String categoryId) =>
      'product-list?party_id=$partyId&category_id=$categoryId';

  /// Cart
  static const String cart = 'cart-list';

  /// Broker Cart List By Party Id
  static String cartByPartyId(String partyId) => 'cart-list/$partyId';

  /// Cart Update
  static const String cartUpdate = 'cart-update';

  /// Cart Update KattaType
  static const String cartUpdateKattaType = 'cart-update-kattatype';

  /// Place Order
  static const String placeOrder = 'order-place';

  /// Payment comment
  static const String paymentComment = 'payment-create';

  /// Bill PDF
  static String billPdf(String billId) => 'bill-pdf/$billId';

  /// Orders List
  static const String orderList = 'order-list';

  /// Order Status Update
  static const String orderStatusUpdate = 'party-order-status-update';

  /// Order by id
  static String orderById(String billId) => 'order-view/$billId';

  /// Order by id
  static String cancelOrder(String orderId) => 'order-cancel/$orderId';

  /// Address List
  static const String addressList = 'party-addresses';

  static String addressListById(String addressId) =>
      'party-addresses/$addressId';

  /// Add Address
  static const String addAddress = 'party-addresses-add';

  /// Set Default
  static const String setDefault = 'party-addresses-default';

  /// State
  static const String states = 'states';

  /// Update Address
  static String updateAddress(String addressId) =>
      'party-addresses-update/$addressId';

  /// Delete Address
  static String deleteAddress(String addressId) =>
      'party-addresses-delete/$addressId';

  /// Address by id
  static String addressById(String addressId) =>
      'party-addresses-show/$addressId';

  /// Broker Party Order List
  static String partyOrderList(String orderId) => 'party-order-list/$orderId';

  /// Bill Chat
  static String billChat(String billId) => 'bill-chats/$billId';

  /// Post Chat
  static const String addChat = 'bill-chats';

  /// Delete Chat
  static const String deleteChat = 'delete-chats';

  /// Sub Categories
  static String subCategoriesList(String categoryId) =>
      'subcategories/$categoryId';

  /// Categories List
  static const String categoriesList = 'categories';
}
