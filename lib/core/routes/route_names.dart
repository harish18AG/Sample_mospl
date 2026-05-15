/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

class RouteNames {
  const RouteNames._();

  static const initial = splash;

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const welcome = '/welcome';
  static const signin = '/signin';
  static const signup = '/signup';
  static const forgotPassword = '/forgot-password';
  static const otpVerification = '/otp-verification';
  static const resetPassword = '/reset-password';
  static const home = '/home';
  static const categories = '/categories';
  static const products = '/products';
  static const productDetails = '/product-details';
  static const productGallery = '/product-gallery';
  static const search = '/search';
  static const filters = '/filters';
  static const sort = '/sort';
  static const wishlist = '/wishlist';
  static const cart = '/cart';
  static const checkout = '/checkout';
  static const addresses = '/addresses';
  static const addAddress = '/add-address';
  static const paymentMethods = '/payment-methods';
  static const razorpayPayment = '/razorpay-payment';
  static const orderSuccess = '/order-success';
  static const orderFailed = '/order-failed';
  static const myOrders = '/my-orders';
  static const orderDetails = '/order-details';
  static const orderTracking = '/order-tracking';
  static const reviews = '/reviews';
  static const notifications = '/notifications';
  static const offers = '/offers';
  static const profile = '/profile';
  static const editProfile = '/edit-profile';
  static const settings = '/settings';
  static const changePassword = '/change-password';
  static const privacySecurity = '/privacy-security';
  static const darkMode = '/dark-mode';
  static const languageSelection = '/language-selection';
  static const jennyAiSettings = '/jenny-ai-settings';
  static const help = '/help';
  static const faq = '/faq';
  static const contactUs = '/contact-us';
  static const aboutMospl = '/about-mospl';
  static const privacyPolicy = '/privacy-policy';
  static const termsConditions = '/terms-conditions';
  static const chatbot = '/chatbot';
  static const adminLogin = '/admin-login';
  static const adminDashboard = '/admin-dashboard';
  static const adminRevenue = '/admin-revenue';
  static const adminSalesAnalytics = '/admin-sales-analytics';
  static const adminBarChartReports = '/admin-bar-chart-reports';
  static const adminAddProduct = '/admin-add-product';
  static const adminEditProduct = '/admin-edit-product';
  static const adminDeleteProduct = '/admin-delete-product';
  static const adminManageCategories = '/admin-manage-categories';
  static const adminManageOrders = '/admin-manage-orders';
  static const adminManageCustomers = '/admin-manage-customers';
  static const adminManageReviews = '/admin-manage-reviews';
  static const adminStockAlerts = '/admin-stock-alerts';
  static const adminNotificationsManager = '/admin-notifications-manager';
  static const adminPaymentReports = '/admin-payment-reports';
  static const adminProductPerformanceReport = '/admin-product-performance-report';
  static const flashSale = '/flash-sale';
  static const newArrivals = '/new-arrivals';
  static const bestSellers = '/best-sellers';
  static const featuredProducts = '/featured-products';
  static const recentlyViewed = '/recently-viewed';
  static const compareProducts = '/compare-products';
  static const leatherCareGuide = '/leather-care-guide';
  static const returnPolicy = '/return-policy';
  static const refundStatus = '/refund-status';
  static const invoice = '/invoice';
  static const trackShipment = '/track-shipment';
  static const storeLocator = '/store-locator';
  static const loyaltyRewards = '/loyalty-rewards';
  static const giftCards = '/gift-cards';
  static const couponApply = '/coupon-apply';
  static const sizeGuide = '/size-guide';
  static const personalization = '/personalization';
  static const productQuestion = '/product-question';
  static const supportTicket = '/support-ticket';
  static const adminCoupons = '/admin-coupons';
  static const adminBanners = '/admin-banners';
  static const adminInventory = '/admin-inventory';

  static const all = <String>[
    splash,
    onboarding,
    welcome,
    signin,
    signup,
    forgotPassword,
    otpVerification,
    resetPassword,
    home,
    categories,
    products,
    productDetails,
    productGallery,
    search,
    filters,
    sort,
    wishlist,
    cart,
    checkout,
    addresses,
    addAddress,
    paymentMethods,
    razorpayPayment,
    orderSuccess,
    orderFailed,
    myOrders,
    orderDetails,
    orderTracking,
    reviews,
    notifications,
    offers,
    profile,
    editProfile,
    settings,
    changePassword,
    privacySecurity,
    darkMode,
    languageSelection,
    jennyAiSettings,
    help,
    faq,
    contactUs,
    aboutMospl,
    privacyPolicy,
    termsConditions,
    chatbot,
    adminLogin,
    adminDashboard,
    adminRevenue,
    adminSalesAnalytics,
    adminBarChartReports,
    adminAddProduct,
    adminEditProduct,
    adminDeleteProduct,
    adminManageCategories,
    adminManageOrders,
    adminManageCustomers,
    adminManageReviews,
    adminStockAlerts,
    adminNotificationsManager,
    adminPaymentReports,
    adminProductPerformanceReport,
    flashSale,
    newArrivals,
    bestSellers,
    featuredProducts,
    recentlyViewed,
    compareProducts,
    leatherCareGuide,
    returnPolicy,
    refundStatus,
    invoice,
    trackShipment,
    storeLocator,
    loyaltyRewards,
    giftCards,
    couponApply,
    sizeGuide,
    personalization,
    productQuestion,
    supportTicket,
    adminCoupons,
    adminBanners,
    adminInventory,
  ];
}
