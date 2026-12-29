import 'package:flutter/material.dart';
import 'theme.dart';
import 'pages/page_demarrage.dart';
import 'pages/page_accueil.dart';
import 'pages/page_bibliotheque.dart';
import 'pages/page_notes.dart';
import 'pages/page_annonces.dart';
import 'pages/page_communaute.dart';
import 'pages/page_logements.dart';
import 'pages/page_boutique.dart';
import 'pages/page_profil.dart';
void main() { WidgetsFlutterBinding.ensureInitialized(); runApp(const MonApplication()); }
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Campus Élite', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: bleuEsmt, scaffoldBackgroundColor: const Color(0xFFF5F7FB)),
    initialRoute: '/demarrage',
    routes: {
      '/demarrage': (_) => const PageDemarrage(),
      '/accueil': (_) => const PageAccueil(),
      '/bibliotheque': (_) => const PageBibliotheque(),
      '/notes': (_) => const PageNotes(),
      '/annonces': (_) => const PageAnnonces(),
      '/communaute': (_) => const PageCommunaute(),
      '/logements': (_) => const PageLogements(),
      '/boutique': (_) => const PageBoutique(),
      '/profil': (_) => const PageProfil(),
    },
    onUnknownRoute: (_) => MaterialPageRoute(builder: (_) => const PageAccueil()),
  );
}
