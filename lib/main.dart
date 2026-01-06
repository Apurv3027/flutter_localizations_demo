import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'l10n/generated/app_localizations.dart';
import 'providers/locale_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => LocaleProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocaleProvider>(context).locale;

    return MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LocaleProvider>(context);
    final current = provider.locale.languageCode;

    return Scaffold(
      appBar: provider.isLoading
          ? null
          : AppBar(
              title: Text(AppLocalizations.of(context)!.appTitle),
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: current,
                      icon: const Icon(Icons.language, color: Colors.white),
                      // dropdownColor: Theme.of(context).primaryColor,
                      onChanged: (value) {
                        if (value == null) return;
                        provider.setLocaleByCode(value);
                      },
                      items: provider.languages.map((lang) {
                        return DropdownMenuItem(
                          value: lang.code,
                          child: Row(
                            children: [
                              if (lang.flagAsset != null)
                                Image.asset(
                                  lang.flagAsset!,
                                  width: 24,
                                  height: 24,
                                )
                              else
                                Text(
                                  lang.flagEmoji ?? '',
                                  style: const TextStyle(fontSize: 20),
                                ),
                              const SizedBox(width: 8),
                              Text(lang.name),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  AppLocalizations.of(context)!.appDescription,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
    );
  }
}
