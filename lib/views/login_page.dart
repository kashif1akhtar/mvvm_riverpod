import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_pop/l10n/app_localizations.dart';
import 'package:mvvm_pop/viewmodels/auth_viewmodel.dart';
import 'package:mvvm_pop/viewmodels/local_view_model.dart';
import 'package:mvvm_pop/viewmodels/theme_view_model.dart';
import 'counter_page.dart';
import 'signup_page.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usernameController = TextEditingController();
    final passwordController = TextEditingController();
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.login),
        actions: [
          _buildLanguageDropdown(context, ref),
          IconButton(
            icon: Icon(ref.watch(themeViewModelProvider).isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => ref.read(themeViewModelProvider.notifier).toggleTheme(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usernameController,
              decoration: InputDecoration(labelText: localizations.username),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: localizations.password),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final result = await ref.read(loginProvider({
                  'username': usernameController.text,
                  'password': passwordController.text,
                }).future);
                if (result == 'Success') {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const CounterPage()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(result)),
                  );
                }
              },
              child: Text(localizations.login),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignUpPage()),
                );
              },
              child: Text(localizations.signUpPrompt),
            ),
            const SizedBox(height: 20),
            Text(
              localizations.selectLanguage,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    ref.read(localizationViewModelProvider.notifier).setLocale(const Locale('en', ''));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ref.watch(localizationViewModelProvider) == const Locale('en', '')
                        ? Theme.of(context).primaryColor
                        : null,
                  ),
                  child: Text(localizations.english),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    ref.read(localizationViewModelProvider.notifier).setLocale(const Locale('es', ''));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ref.watch(localizationViewModelProvider) == const Locale('es', '')
                        ? Theme.of(context).primaryColor
                        : null,
                  ),
                  child: Text(localizations.spanish),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageDropdown(BuildContext context, WidgetRef ref) {
    return DropdownButton<Locale>(
      value: ref.watch(localizationViewModelProvider),
      items: const [
        DropdownMenuItem(value: Locale('en', ''), child: Text('English')),
        DropdownMenuItem(value: Locale('es', ''), child: Text('Español')),
      ],
      onChanged: (locale) {
        if (locale != null) {
          ref.read(localizationViewModelProvider.notifier).setLocale(locale);
        }
      },
    );
  }
}