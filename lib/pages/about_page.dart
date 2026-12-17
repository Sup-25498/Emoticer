import 'package:emotic/core/open_root_scaffold_drawer.dart';
import 'package:emotic/pages/about_page_widgets/about_foreground.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.about),
          leading: DrawerButton(
            onPressed: context.openRootScaffoldDrawer,
          ),
        ),
        body: const Center(
          child: Stack(
            children: [
              AboutForeground(),
            ],
          ),
        ),
      ),
    );
  }
}
