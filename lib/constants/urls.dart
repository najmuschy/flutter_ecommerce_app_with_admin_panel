class Urls{

  //auth
  static final String _base = 'https://ecommerce-clone-server-2g16.onrender.com' ;
  static final String getUserDataUrl = '$_base/' ;
  static final String verifyTokenUrl = '$_base/verifyToken' ;
  static final String signUpUrl = '$_base/api/signUp';
  static final String signInUrl = '$_base/api/signIn';

  //product
  static String getProductsByCategory(String category) => '$_base/api/products?category=$category';
  static String getProductsBySearch(String query) => '$_base/api/products/search/$query';
  static String postProductRating =  '$_base/api/products/rate-product';
  static String getDealOfTheDay = '$_base/api/products/get-deal-of-the-day' ;



  //user
  static String addToCart = '$_base/api/user/add-to-cart';
  static String deleteFromCart(String id) => '$_base/api/user/delete-from-cart/$id';
  static String completeOrder = '$_base/api/user/complete-order';
  static String fetchMyOrders = '$_base/api/user/me/get-orders';
  static String saveUserAddress = '$_base/api/user/save-user-address';

  //admin
  static final String adminPostProduct = '$_base/admin/post-product';
  static final String adminGetProducts = '$_base/admin/get-products';
  static final String adminGetOrders = '$_base/admin/get-all-orders';
  static final String adminGetAnalytics = '$_base/admin/get-analytics';

  static String adminDeleteProduct = '$_base/admin/delete-product';
  static String updateOrderStatus = '$_base/admin/change-order-status';
}