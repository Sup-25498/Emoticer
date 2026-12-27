import 'package:emotic/core/app_theme.dart';
import 'package:emotic/core/init_setup.dart';
import 'package:emotic/core/routes.dart';
import 'package:emotic/core/settings.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:emotic/pages/bottom_sheet_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'core/init_setup.dart' as init;

const processTextChannel = MethodChannel('process_text');

// Adds Bottom Sheet Style to their page.
void showProcessTextSheet(String text, String mode) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final context = Routes.rootContext;
    if (context == null) return;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final isSmallScreen = screenHeight < 640;
    openFullApp = false;
    showModalBottomSheet(
      context: context,
      isScrollControlled: false,
      scrollControlDisabledMaxHeightRatio: isSmallScreen ? 1 : 0.7,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => DefaultTabController(
        // Tabs Of Bottom Sheet
        length: 3,
        initialIndex: mode == 'fancy' ? 2 : mode == 'emotipic' ? 1 : 0,
        child: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(icon: SizedBox(width: 24, height: 24, child: Center(child: Transform.translate(offset: Offset(0, -4), child: Text('ツ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)))))),
                Tab(icon: Icon(Icons.collections)),
                Tab(icon: Icon(Icons.text_fields)),
              ],
            ),
            Expanded(
              child: TabBarView(
               physics: const NeverScrollableScrollPhysics(),
                children: [
                  BottomSheetPage(
                    mode: 'emoticon',
                    inputText: text,
                  ),
                  BottomSheetPage(
                    mode: 'emotipic',
                    inputText: text,
                  ),
                  BottomSheetPage(
                    mode: 'fancy',
                    inputText: text,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      if (!openFullApp)
      processTextChannel.invokeMethod('returnProcessedText', '');
      },
    );
  });
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initSetup();
// ProcessTextActivity's channel from kotlin to dart; for working correctly
  processTextChannel.setMethodCallHandler((call) async {
    if (call.method != 'processText') return;
    final args = call.arguments as Map;
    showProcessTextSheet(args['text'] as String, args['mode'] as String);
  });

  runApp(const EmoticApp());
}

class EmoticApp extends StatelessWidget {
  const EmoticApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GlobalSettingsCubit(
        globalsettingsSource: init.sl(),
      ),
      child: BlocBuilder<GlobalSettingsCubit, GlobalSettingsState>(
        builder: (context, state) {
          final settings = switch (state) {
            GlobalSettingsLoaded(:final settings) => settings,
            _ => null,
          };
          final useEnglish = settings?.useEnglish ?? false;
          final useRtl = settings?.useRtl ?? false;

          return DynamicColorBuilder(
            builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                title: 'Emotic',
  // For Optional English Usage
                locale: useEnglish ? const Locale('en') : null,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                builder: (context, child) {
  // Way to resolve TopBar and NavBar of Android System UI
                  final isDark = Theme.of(context).brightness == Brightness.dark;
                  final scheme = Theme.of(context).colorScheme;
                  return AnnotatedRegion<SystemUiOverlayStyle>(
                    value: SystemUiOverlayStyle(
                      statusBarIconBrightness:
                          isDark ? Brightness.light : Brightness.dark,
                      systemNavigationBarColor: isDark ? scheme.surfaceContainerLow : Color.alphaBlend(scheme.surface.withValues(alpha: 0.2), Colors.white,),
                      systemNavigationBarIconBrightness:
                          isDark ? Brightness.light : Brightness.dark,
                    ),
  // Option to change from [Left-To-Right] to [Right-To-Left]; there's some breaks with rtl for now..
                    child: Directionality(
                      textDirection: useRtl ? TextDirection.rtl : TextDirection.ltr,
                      child: child ?? const SizedBox.shrink(),
                    ),
                  );
                },
                localeResolutionCallback: (deviceLocale, supportedLocales) {
  if (deviceLocale == null) return supportedLocales.first;

  // Fix that if country of lang .arb doesn't exist, The language doesn't fall back to non-specific country..
  for (final supported in supportedLocales) {
    if (supported.languageCode == deviceLocale.languageCode &&
        supported.scriptCode == deviceLocale.scriptCode) {
      return supported;
    }
  }

  // Fall back to any supported locale with the same language. 
  for (final supported in supportedLocales) {
    if (supported.languageCode == deviceLocale.languageCode) {
      return supported;
    }
  }

  return supportedLocales.first;
},

                theme: getAppTheme(
                  colorScheme: lightDynamic,
                  brightness: Brightness.light,
                  isCatppuccinLatte: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isCatppuccinLatte
                      : false,
                  isNord: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isNord
                      : false,
                  isEverforestLight: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isEverforestLight
                      : false,
                ),
                darkTheme: getAppTheme(
                  colorScheme: darkDynamic,
                  brightness: Brightness.dark,
                  isPureBlack: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isPureBlack
                      : false,
                  isCatppuccin: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isCatppuccin
                      : false,
                  isCatppuccinFrappe: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isCatppuccinFrappe
                      : false,
                  isCatppuccinMacchiato: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isCatppuccinMacchiato
                      : false,
                  isNordDark: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isNordDark
                      : false,
                  isNordBlack: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isNordBlack
                      : false,
                  isEverforest: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isEverforest
                      : false,
                  isEverforestBlack: (state is GlobalSettingsLoaded)
                      ? state.settings.emoticThemeMode.isEverforestBlack
                      : false,
                ),
                themeMode: (state is GlobalSettingsLoaded)
                    ? state.settings.emoticThemeMode.toThemeMode()
                    : ThemeMode.system,
                routerConfig: Routes.router,
              );
            },
          );
        },
      ),
    );
  }
}
