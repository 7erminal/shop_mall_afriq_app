class ApiPaths{
  static const baseUrl = "https://api.shopmallafrik.com";

  // API
  static const apiBaseUrl = "$baseUrl/v1";

  // User
  // Register API endpoint
  static const register = "$baseUrl/core/register/";
  static const login = "$baseUrl/core/sign-in/";
  static const refreshToken = "$baseUrl/core/refresh-access-token/";

  static const user = "$baseUrl/core/me/";

  // Items
  static const itemsBaseUrl = "$apiBaseUrl/items";
  static const getItems = "$itemsBaseUrl/get-items";

  static const getCategories = "$itemsBaseUrl/get-categories";
  static const getFeatures = "$itemsBaseUrl/get-features";
  static const getPurposes = "$itemsBaseUrl/get-purposes";

  // Order
  static const orderBaseUrl = "$apiBaseUrl/orders";

  // place order
  static const placeOrder = "$orderBaseUrl/place-order-request";

  // get orders
  static const getOrders = "$orderBaseUrl/get-orders";
  static String getOrder(String orderId) => "$orderBaseUrl/get-order/$orderId";


  // Payments
  static const paymentBaseUrl = "$apiBaseUrl/payments";

  // Currencies
  // Currencies API endpoint
  static const currencies = "$apiBaseUrl/currencies/";

  // Configs
  static const configs = "$apiBaseUrl/configs/";

  // FX rates
  static const fx = "$apiBaseUrl/fx/";

  // Units
  static const units = "$apiBaseUrl/units/";

  // Receipts
  static const receipts = "$apiBaseUrl/receipts/";
  static String records({String? receiptId}) =>
      "$apiBaseUrl/receipts/${receiptId ?? ""}/records/";
}
