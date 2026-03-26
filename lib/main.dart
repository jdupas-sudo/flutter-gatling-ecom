import 'package:flutter/material.dart';
import 'app.dart';
import 'core/di/injection.dart';
import 'core/network/session_manager.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();

  final appRouter = AppRouter(sessionManager: sl<SessionManager>());

  runApp(GatlingEcommerceApp(appRouter: appRouter));
}
