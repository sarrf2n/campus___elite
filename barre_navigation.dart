import 'package:flutter/material.dart';
class BarreNavigation extends StatelessWidget {
  const BarreNavigation({super.key});
  static const routes = ['/accueil', '/notes', '/boutique', '/profil'];
  @override
  Widget build(BuildContext context) {
    final index = routes.indexOf(ModalRoute.of(context)?.settings.name ?? '');
    if (index < 0) return const SizedBox.shrink();
    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (i) {
        if (i != index) Navigator.pushReplacementNamed(context, routes[i]);
      },
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Accueil'),
        NavigationDestination(icon: Icon(Icons.description_outlined), selectedIcon: Icon(Icons.description), label: 'Notes'),
        NavigationDestination(icon: Icon(Icons.shopping_bag_outlined), selectedIcon: Icon(Icons.shopping_bag), label: 'Boutique'),
        NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
      ],
    );
  }
}
