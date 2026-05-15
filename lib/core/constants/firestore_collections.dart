/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

class FirestoreCollections {
  static const users = 'users';
  static const admins = 'admins';
  static const products = 'products';
  static const categories = 'categories';
  static const carts = 'carts';
  static const wishlists = 'wishlists';
  static const orders = 'orders';
  static const addresses = 'addresses';
  static const payments = 'payments';
  static const reviews = 'reviews';
  static const notifications = 'notifications';
  static const chatbotMessages = 'chatbot_messages';
}
