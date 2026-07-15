import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_5/core/constants/app_constants.dart';
import 'package:flutter_application_5/core/constants/theme_controller.dart';
import 'package:flutter_application_5/core/services/get_it_services.dart';
import 'package:flutter_application_5/core/services/shared_pref.dart';
import 'package:flutter_application_5/features/cities/prsrentation/views/home_view.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/constants/theme/app_theme.dart';
import 'generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppConstants.initSupabase();
  SharedPref.initSharedPref();
  initGitIt();
  final themeController = ThemeController();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(
    Directionality(
      textDirection: TextDirection.rtl,
      child: MyApp(themeController: themeController),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.themeController});
  final ThemeController themeController;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeController,
      builder: (context, _) {
        return ScreenUtilInit(
          designSize: Size(390, 844),
          child: MaterialApp(
            title: 'ecommerce',
            localizationsDelegates: [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            locale: Locale('ar'),
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeController.themeMode,
            home: CitiesView(themeController: themeController),
          ),
        );
      },
    );
  }
}
