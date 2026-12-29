import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';
class PageProfil extends StatefulWidget {
  const PageProfil({super.key});
  @override
  State<PageProfil> createState() => _PageProfilState();
}
class _PageProfilState extends State<PageProfil> {
  final nom = TextEditingController();
  final formation = TextEditingController();
  final matricule = TextEditingController();
  bool pret = false;
  @override
  void initState() { super.initState(); _charger(); }
  Future<void> _charger() async {
    final p = await SharedPreferences.getInstance();
    nom.text = p.getString('profil_prenom') ?? prenomEtudiant;
    formation.text = p.getString('profil_filiere') ?? filiere;
    matricule.text = p.getString('profil_matricule') ?? '';
    if (mounted) setState(() => pret = true);
  }
  Future<void> _sauver() async {
    if (nom.text.trim().isEmpty || formation.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Renseigne ton nom et ta filière.'))); return;
    }
    final p = await SharedPreferences.getInstance();
    await p.setString('profil_prenom', nom.text.trim());
    await p.setString('profil_filiere', formation.text.trim());
    await p.setString('profil_matricule', matricule.text.trim());
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil enregistré.')));
  }
  @override
  void dispose() { nom.dispose(); formation.dispose(); matricule.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => CadrePage(titre: 'Mon profil', corps: !pret ? const Center(child: CircularProgressIndicator()) :
    ListView(padding: const EdgeInsets.all(20), children: [
      const Center(child: CircleAvatar(radius: 48, backgroundColor: bleuEsmt, child: Icon(Icons.person, size: 52, color: Colors.white))),
      const SizedBox(height: 20),
      TextField(controller: nom, decoration: const InputDecoration(labelText: 'Prénom ou nom', border: OutlineInputBorder())),
      const SizedBox(height: 14),
      TextField(controller: formation, decoration: const InputDecoration(labelText: 'Filière', border: OutlineInputBorder())),
      const SizedBox(height: 14),
      TextField(controller: matricule, decoration: const InputDecoration(labelText: 'Matricule', border: OutlineInputBorder())),
      const SizedBox(height: 18),
      FilledButton.icon(onPressed: _sauver, icon: const Icon(Icons.save), label: const Text('Enregistrer')),
      const SizedBox(height: 10),
      const Text('Établissement : ESMT', textAlign: TextAlign.center),
    ]));
}
