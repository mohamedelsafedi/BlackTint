

class URL {
    // https://addedpower.store/api/front/sliders
    // https://cleandemo.geniusocean.net/auto-parts/
    // https://addedpower.store/
    static const String baseUrl = "https://blacktint.store/";

    static const String settings = '${baseUrl}api/front/settings?name=generalsettings';
    static const String pageSettings = '${baseUrl}api/front/settings?name=pagesettings';
    static const String currencies = '${baseUrl}api/front/currencies';
    static const String countries = '${baseUrl}api/front/get/countries';
    static const int paginate = 16;
    static const String signIn = '${baseUrl}api/user/login';
    static const String signUp = '${baseUrl}api/user/registration';
    static const String refreshToken = '${baseUrl}api/user/refresh/token';
    static const String user = '${baseUrl}api/user/details';
    static const String userDashboard = '${baseUrl}api/user/dashboard';
    static const String updateProfile = '${baseUrl}api/user/profile/update';
    static const String resetPassword = '${baseUrl}api/user/forgot';
    static const String resetPasswordSubmit = '${baseUrl}api/user/forgot/submit';
    static const String changePassword = '${baseUrl}api/user/password/update';
    static const String deleteAccount = '${baseUrl}api/user/delete';


    static const String sliders = '${baseUrl}api/front/sliders';
    static const String arrival = '${baseUrl}api/front/arrival';
    static const String dealOfTheDay = '${baseUrl}api/front/deal-of-day';
    static const String searchProducts = '${baseUrl}api/front/search';
    static String allProducts({String? highlight}) => '${baseUrl}api/front/products?${highlight!=null ? 'highlight=$highlight&' : ''}paginate=$paginate';
    static const String largeBanner = '${baseUrl}api/front/banners?type=Large';
    static const String topBanner = '${baseUrl}api/front/banners?type=TopSmall';
    static const String bottomBanner = '${baseUrl}api/front/banners?type=BottomSmall';
    static const String partners = '${baseUrl}api/front/partners';
    static const String blogs = '${baseUrl}api/front/blogs';
    static const String faq = '${baseUrl}api/front/faqs';
    static const String supportPages = '${baseUrl}api/front/pages';
    static const String contactUs = '${baseUrl}api/front/contactmail';

    static const String category = '${baseUrl}api/front/categories';
    static String productDetails(String id) => '${baseUrl}api/front/product/$id/details';
    static String productReviewStore = '${baseUrl}api/user/reviewsubmit';
    static String productCommentStore = '${baseUrl}api/user/commentstore';
    static String productCommentUpdate = '${baseUrl}api/user/commentupdate';
    static String productCommentDelete(int id) => '${baseUrl}api/user/comment/$id/delete';
    static String productCommentReplyStore = '${baseUrl}api/user/replystore';
    static String productCommentReplyUpdate = '${baseUrl}api/user/replyupdate';
    static String productCommentReplyDelete(int id) => '${baseUrl}api/user/reply/$id/delete';

    static const String favouriteProducts = '${baseUrl}api/user/wishlists?sort=price_asc';
    static const String addToFavourite = '${baseUrl}api/user/wishlist/add';
    static const String removeFavourite = '${baseUrl}api/user/wishlist/remove/';
    static const String orders = '${baseUrl}api/user/orders';
    static const String withdraws = '${baseUrl}api/user/withdraws';
    static const String rewards = '${baseUrl}api/user/reword/get';
    static const String convertPoint = '${baseUrl}api/user/reword/store';
    static const String submitWithdraw = '${baseUrl}api/user/withdraw/create';
    static const String deposits = '${baseUrl}api/user/deposits';
    static const String disputes = '${baseUrl}api/user/disputes';
    static const String tickets = '${baseUrl}api/user/tickets';
    static const String ticketReply = '${baseUrl}api/user/ticket-dispute/message/store';
    static String deleteDisputesAndTicket(String id) => '${baseUrl}api/user/ticket-dispute/$id/delete';
    static const String storeDisputesAndTicket = '${baseUrl}api/user/ticket-dispute/store';
    static const String messages = '${baseUrl}api/user/messages';
    static const String messagesStore = '${baseUrl}api/user/message/store';
    static String messagesDelete(int id) => '${baseUrl}api/user/message/$id/delete';
    static const String messagesReply = '${baseUrl}api/user/message/post';
    static const String transactions = '${baseUrl}api/user/transactions';
    static const String orderTracking = '${baseUrl}api/front/ordertrack?order_number=';
    static const String depositStore = '${baseUrl}api/user/deposit/store';
    static const String paymentGateways = '${baseUrl}api/user/withdraw/methods/field';

    static const String checkCoupon = '${baseUrl}api/front/get/coupon-code?coupon=';
    static const String getShippingMethods = '${baseUrl}api/front/vendor/wise/shipping-packaging?vendor_ids=';
    static const String getAllShippingMethods = '${baseUrl}api/front/get-shipping-packaging';
    static const String checkout = '${baseUrl}api/front/checkout'; //api/front/checkout
}
