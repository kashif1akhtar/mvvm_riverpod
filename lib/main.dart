import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_pop/theme/theme.dart';
import 'package:mvvm_pop/l10n/app_localizations.dart';
import 'package:mvvm_pop/viewmodels/local_view_model.dart';
import 'package:mvvm_pop/viewmodels/theme_view_model.dart';
import 'package:mvvm_pop/views/banking_dashboard.dart';
import 'package:mvvm_pop/views/counter_page.dart';
import 'package:mvvm_pop/views/login_page.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localizationViewModelProvider);
    final themeMode = ref.watch(themeViewModelProvider);

    return MaterialApp(
      title: 'Riverpod MVVM Demo',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode.isDark ? ThemeMode.dark : ThemeMode.light,
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''),
        Locale('es', ''),
      ],
      home: ResponsiveBankingDashboard(),
    );
  }
}
