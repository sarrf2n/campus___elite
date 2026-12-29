import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';
import '../widgets/menu_lateral.dart';
import '../widgets/barre_navigation.dart';
const services = [
  (Icons.local_library, 'Bibliothèque', 'Cours, TD & annales', Color(0xFFDCE6FA), Color(0xFF6F8FD6), '/bibliotheque'),
  (Icons.fact_check, 'Mes Notes', 'Notes & moyennes', Color(0xFFD8F3EA), Color(0xFF4FB38C), '/notes'),
  (Icons.campaign, 'Annonces', 'Infos officielles', Color(0xFFFFE8CC), Color(0xFFE8963A), '/annonces'),
  (Icons.groups, 'Communauté', 'Échanges & entraide', Color(0xFFEBDDFA), Color(0xFF9B6FD0), '/communaute'),
  (Icons.home, 'Logements', 'Recherche & colocation', Color(0xFFD3F0F6), Color(0xFF3AA9BF), '/logements'),
  (Icons.shopping_bag, 'Boutique', 'Étudiants entrepreneurs', Color(0xFFFFD9DE), Color(0xFFE5626F), '/boutique'),
];
class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});
  @override
  State<PageAccueil> createState() => _PageAccueilState();
}
class _PageAccueilState extends State<PageAccueil> {
  String prenom = prenomEtudiant;
  String formation = filiere;
  @override
  void initState() { super.initState(); _charger(); }
  Future<void> _charger() async {
    final p = await SharedPreferences.getInstance();
    if (mounted) setState(() { prenom = p.getString('profil_prenom') ?? prenomEtudiant; formation = p.getString('profil_filiere') ?? filiere; });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    drawer: const MenuLateral(), bottomNavigationBar: const BarreNavigation(),
    body: Column(children: [
      Container(color: bleuEsmt, child: SafeArea(bottom: false, child: Column(children: [
        Row(children: [
          Builder(builder: (ctx) => IconButton(onPressed: () => Scaffold.of(ctx).openDrawer(), icon: const Icon(Icons.menu, color: Colors.white))),
          const Text('ESMT', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          const Expanded(child: Text('ÉCOLE SUPÉRIEURE MULTINATIONALE\nDES TÉLÉCOMMUNICATIONS', style: TextStyle(color: Colors.white70, fontSize: 8))),
          IconButton(onPressed: () => Navigator.pushNamed(context, '/annonces'), icon: const Icon(Icons.notifications_none, color: Colors.white)),
        ]),
        Padding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 10), child: Row(children: [
          const Icon(Icons.person, color: Colors.white70, size: 18), const SizedBox(width: 7),
          Expanded(child: Text('Bonjour, $prenom • $formation', maxLines: 1, overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
        ])),
      ]))),
      Expanded(child: LayoutBuilder(builder: (context, contraintes) {
        final compact = contraintes.maxHeight < 590;
        return ListView(padding: const EdgeInsets.all(10), children: [
          Container(padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: const Color(0xFFFFEBD0), borderRadius: BorderRadius.circular(10)),
            child: const Row(children: [Icon(Icons.warning_amber_rounded, color: Color(0xFFE8963A)), SizedBox(width: 8),
              Expanded(child: Text('Rappel : paiement scolarité (31 janvier)', style: TextStyle(fontSize: 12)))])),
          const SizedBox(height: 9),
          const Text('Mes Services Étudiants', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: services.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 7, crossAxisSpacing: 7,
              mainAxisExtent: compact ? 90 : 106),
            itemBuilder: (context, i) {
              final (icone, titre, sous, fond, bord, route) = services[i];
              return InkWell(onTap: () => Navigator.pushNamed(context, route), borderRadius: BorderRadius.circular(12),
                child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: fond, borderRadius: BorderRadius.circular(12), border: Border.all(color: bord)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Icon(icone, color: bord, size: compact ? 22 : 27),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(titre, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                      Text(sous, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: Colors.black54)),
                    ]),
                  ])));
            },
          ),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Actualités du campus', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            TextButton(onPressed: () => Navigator.pushNamed(context, '/annonces'), child: const Text('Voir tout')),
          ]),
          const Card(child: ListTile(leading: Icon(Icons.groups, color: bleuEsmt), title: Text('Conférence IA & 5G — Amphi A'),
            subtitle: Text('Événement de démonstration • Campus Dakar'))),
        ]);
      })),
    ]),
  );
}
