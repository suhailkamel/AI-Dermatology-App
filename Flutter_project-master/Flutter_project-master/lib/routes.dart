import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:skin_fungus_ui_only/core/constant/route.dart';
import 'package:skin_fungus_ui_only/home_binding.dart';
import 'package:skin_fungus_ui_only/views/analysis_screen.dart';
import 'package:skin_fungus_ui_only/views/auth/auth_gate.dart';
import 'package:skin_fungus_ui_only/views/auth/login.dart';
import 'package:skin_fungus_ui_only/views/home_screen.dart';
import 'package:skin_fungus_ui_only/views/auth/signup.dart';
import 'package:skin_fungus_ui_only/views/auth/successsingup.dart';
import 'package:skin_fungus_ui_only/views/auth/verfiycodesingup.dart';
import 'package:skin_fungus_ui_only/views/result_screen.dart';
import 'package:skin_fungus_ui_only/views/splash_screen.dart';


List<GetPage<dynamic>>? routes = [
  GetPage(name: AppRoute.initialRoute, page: () => const SplashScreen()),
  GetPage(name: AppRoute.authGate, page: () => const AuthGate()),
  GetPage(name: AppRoute.login, page: () => const Login()),
  GetPage(name: AppRoute.singup, page: () => const Singup()),
  GetPage(name: AppRoute.verfiycodesingup, page: () => const Verfiycodesingup()),
  GetPage(name: AppRoute.Successsingup, page: () => const Successsingup()),
  GetPage(name: AppRoute.home, page: () => const HomeScreen(), binding: HomeBinding(),),
  GetPage(name: AppRoute.analysis, page: () => AnalysisScreen()),
  GetPage(name: AppRoute.result, page: () => ResultScreen()),
];