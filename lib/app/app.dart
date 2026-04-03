import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/app/app_routes.dart';
import 'package:flutter_ecommerce/app/app_theme.dart';
import 'package:flutter_ecommerce/app/providers/language_provider.dart';
import 'package:flutter_ecommerce/features/auth/presentation/screens/splash_screen.dart';
import 'package:flutter_ecommerce/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

class CraftyBayApp extends StatefulWidget {
  const CraftyBayApp({super.key});

  @override
  State<CraftyBayApp> createState() => _CraftyBayAppState();
}

class _CraftyBayAppState extends State<CraftyBayApp> {
  @override
  Widget build(BuildContext context) {
    // return const Placeholder();
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => LanguageProvider())],
      child: Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {
          return MaterialApp(
            initialRoute: SplashScreen.name,
            onGenerateRoute: AppRoutes.routes,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,

            // themeMode: The,
            // GlobalMater
            localizationsDelegates: [
              // AppLocalizations
              AppLocalizations.delegate, // Add this line
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: [
              Locale('en'), // English
              Locale('bn'), // Bangla
            ],
            // locale: Locale('bn'),
            locale: languageProvider.currentLocale,
          );
        },
      ),
    );
  }
}
