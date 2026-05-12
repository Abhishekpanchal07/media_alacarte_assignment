import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/app_theme/app_theme.dart';
import 'package:media_alacarte_assignment/core/constants/global_key_constants.dart';
import 'package:media_alacarte_assignment/core/constants/provider_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/di/di_setup.dart';
import 'package:media_alacarte_assignment/routes/app_route.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    setupLocator();
  } catch (e, s) {
    debugPrint("something failed in initial setup: $e\n$s");
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providers,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        scaffoldMessengerKey: scaffoldMessengerKey,
        title: StringConstants.appName,
        theme: AppTheme.darkTheme(context),
        routerConfig: AppRoute.router,
        builder: BotToastInit(),
      ),
    );
  }
}
