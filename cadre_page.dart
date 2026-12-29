import 'package:flutter/material.dart';
import '../theme.dart';
import 'menu_lateral.dart';
import 'barre_navigation.dart';
class CadrePage extends StatelessWidget {
  final String titre;
  final Widget corps;
  final Widget? bouton;
  const CadrePage({super.key, required this.titre, required this.corps, this.bouton});
  @override
  Widget build(BuildContext context) => Scaffold(
    drawer: const MenuLateral(),
    appBar: AppBar(title: Text(titre), centerTitle: true, backgroundColor: bleuEsmt, foregroundColor: Colors.white),
    body: corps, floatingActionButton: bouton, bottomNavigationBar: const BarreNavigation(),
  );
}
