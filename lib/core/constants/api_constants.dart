class ApiConstants {
  /// Base URL
  static const String baseUrl =
      'https://linkwear.runasp.net/api/';

  // ================= Auth =================

  static const String login =
      'Authentication/Login';

  static const String register =
      'Authentication/register';

  static const String refreshToken =
      'Authentication/refresh-token';

  static const String forgetPassword =
      'Authentication/Forget-password';

  static const String resetPassword =
      'Authentication/reset-password';

  // ================= Account =================

  static const String getProfile =
      'Account/Get-Profile';

  static const String updateProfile =
      'Account/Update-Profile';

  static const String changePassword =
      'Account/Change-Password';

  static const String logout =
      'Account/Logout';

  // ================= Products =================

  static const String getAllProducts =
      'Product';

  static const String addProduct =
      'Product/addProduct';

  static const String updateProduct =
      'Product';

  static const String deleteProduct =
      'Product/';

  static const String getProductById =
      'Product/';

  // ================= Orders =================

  static const String createOrder =
      'Order';

  static const String getMyOrders =
      'Order';

  static const String getOrderById =
      'Order/';

  static const String cancelOrder =
      'Order/cancel/';

  // ================= Supplier =================

  static const String supplierDashboard =
      'Supplier/dashboard';

  static const String supplierOrders =
      'Supplier/orders';

  static const String pendingOrders =
      'Supplier/pending-orders';

  // ================= Suppliers Browse =================

  static const String
  getApprovedSuppliers =
      'Suppliers';

  static const String
  searchSuppliers =
      'SuppliersBrowse/SearchSuppliers';

  static const String
  getSupplierById =
      'SuppliersBrowse/GetSupplierByID/';

  // ================= Notifications =================

  static const String notifications =
      'Notification';

  static const String unreadCount =
      'Notification/unread-count';

  static const String markAsRead =
      'Notification/read/';

  static const String markAllRead =
      'Notification/read-all';

  // ================= Admin =================

  static const String allUsers =
      'Admin/users';

  static const String pendingSuppliers =
      'Admin/pending-suppliers';

  static const String approveSupplier =
      'Admin/approve/';

  static const String rejectSupplier =
      'Admin/reject/';

  static const String allOrders =
      'Admin/orders';
}