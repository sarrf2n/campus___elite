import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';
const logements = [
  ('Chambre meublée', 'Ouakam', 35000, "Proche de l'école, eau et électricité incluses"),
  ('Studio', 'Mermoz', 60000, 'Climatisé, cuisine équipée'),
  ('Colocation (2 places)', 'Yoff', 25000, 'Maison partagée, wifi'),
  ('Chambre simple', 'Parcelles Assainies', 30000, 'Quartier calme, transport proche'),
];
class PageLogements extends StatefulWidget {
  const PageLogements({super.key});
  @override
  State<PageLogements> createState() => _PageLogementsState();
}
class _PageLogementsState extends State<PageLogements> {
  String recherche = '';
  bool petitBudget = false;
  @override
  Widget build(BuildContext context) {
    final liste = logements.where((l) => '${l.$1} ${l.$2}'.toLowerCase().contains(recherche.toLowerCase()) && (!petitBudget || l.$3 <= 40000)).toList();
    return CadrePage(titre: 'Logements', corps: Column(children: [
      Padding(padding: const EdgeInsets.all(12), child: TextField(onChanged: (v) => setState(() => recherche = v),
        decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Quartier ou type de logement', border: OutlineInputBorder()))),
      SwitchListTile(title: const Text('Budget : 40 000 FCFA maximum'), value: petitBudget, onChanged: (v) => setState(() => petitBudget = v)),
      Expanded(child: liste.isEmpty ? const Center(child: Text('Aucun logement trouvé')) : ListView(padding: const EdgeInsets.all(12), children: [
        for (final (titre, quartier, prix, details) in liste) Card(color: Colors.white, child: ListTile(
          leading: const CircleAvatar(backgroundColor: Color(0xFFD3F0F6), child: Icon(Icons.home_work, color: Color(0xFF3AA9BF))),
          title: Text(titre, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('$quartier • $prix FCFA / mois\n$details'), isThreeLine: true,
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coordonnées du propriétaire non renseignées.'))))),
      ])),
    ]));
  }
}
