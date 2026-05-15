/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:intl/intl.dart';
import 'app_constants.dart';

final _currency = NumberFormat.currency(locale: 'en_IN', symbol: AppConstants.currency, decimalDigits: 0);
String inr(num value) => _currency.format(value);
