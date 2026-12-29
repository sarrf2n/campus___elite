import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';
class Doc {
  final String titre, type, matiere;
  const Doc(this.titre, this.type, this.matiere);
}
const docs = [
  Doc('Cours Java : Chapitre 1', 'Cours', 'Java'), Doc('TD Réseaux n°2', 'TD', 'Réseaux'),
  Doc('Devoir Web', 'Devoirs', 'Web'), Doc('Examen Systèmes 2025', 'Examens', 'Systèmes'),
  Doc('Cours Électronique', 'Cours', 'Électronique'), Doc('TD Java : POO', 'TD', 'Java'),
];
class PageBibliotheque extends StatefulWidget {
  const PageBibliotheque({super.key});
  @override
  State<PageBibliotheque> createState() => _PageBibliothequeState();
}
class _PageBibliothequeState extends State<PageBibliotheque> {
  String filtre = 'Tous', recherche = '';
  static const types = ['Tous', 'Cours', 'TD', 'Devoirs', 'Examens'];
  @override
  Widget build(BuildContext context) {
    final liste = docs.where((d) => (filtre == 'Tous' || d.type == filtre) &&
      '${d.titre} ${d.matiere}'.toLowerCase().contains(recherche.toLowerCase())).toList();
    return CadrePage(titre: 'Bibliothèque',
      bouton: FloatingActionButton.extended(backgroundColor: bleuEsmt, foregroundColor: Colors.white,
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Partage de fichiers : fonctionnalité à connecter.'))),
        icon: const Icon(Icons.upload_file), label: const Text('Partager')),
      corps: Column(children: [
        Padding(padding: const EdgeInsets.all(12), child: TextField(onChanged: (v) => setState(() => recherche = v),
          decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Rechercher un document ou une matière', border: OutlineInputBorder()))),
        SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(children: [for (final t in types) Padding(padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(label: Text(t), selected: filtre == t, onSelected: (_) => setState(() => filtre = t)))])),
        Expanded(child: liste.isEmpty ? const Center(child: Text('Aucun document trouvé')) : ListView.builder(itemCount: liste.length, itemBuilder: (ctx, i) {
          final d = liste[i];
          return ListTile(leading: const CircleAvatar(backgroundColor: Color(0xFFDCE6FA), child: Icon(Icons.description, color: bleuEsmt)),
            title: Text(d.titre), subtitle: Text('${d.type} • ${d.matiere}'), trailing: const Icon(Icons.info_outline),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Document de démonstration : ${d.titre}. Aucun PDF associé.'))));
        })),
      ]));
  }
}
