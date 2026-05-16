import 'package:flutter/material.dart';
import '../../presentation/screens/launch/launch_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/register_screen.dart';
import '../../presentation/screens/auth/forgot_password_screen.dart';
import '../../presentation/screens/dashboard/main_screen.dart';
import '../../presentation/screens/payment/payment_screen.dart';
import '../../presentation/screens/order/order_details_screen.dart';
import '../../presentation/screens/order/history_screen.dart';
import '../../presentation/screens/order/show_order_screen.dart';
import '../../presentation/screens/offers/offers_screen.dart';

class AppRoutes {
  static const String launch = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgotPassword';
  static const String main = '/main';
  static const String payment = '/payment';
  static const String orderDetails = '/orderDetails';
  static const String history = '/history';
  static const String showOrder = '/showOrder';
  static const String offers = '/offers';

  static Map<String, WidgetBuilder> get routes => {
        launch: (context) => const LaunchScreen(),
        login: (context) => const LoginScreen(),
        register: (context) => const RegisterScreen(),
        forgotPassword: (context) => const ForgotPasswordScreen(),
        main: (context) => const MainScreen(),
        payment: (context) => const PaymentScreen(),
        orderDetails: (context) => const OrderDetailsScreen(),
        history: (context) => const HistoryScreen(),
        showOrder: (context) => const ShowOrderScreen(),
        offers: (context) => const OffersScreen(),
      };
}
