import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';
class Matiere {
  String nom; double note, coef;
  Matiere(this.nom, this.note, this.coef);
  Map<String, dynamic> toJson() => {'nom': nom, 'note': note, 'coef': coef};
  factory Matiere.fromJson(Map<String, dynamic> j) => Matiere(j['nom'] as String, (j['note'] as num).toDouble(), (j['coef'] as num).toDouble());
}
class PageNotes extends StatefulWidget {
  const PageNotes({super.key});
  @override
  State<PageNotes> createState() => _PageNotesState();
}
class _PageNotesState extends State<PageNotes> {
  List<Matiere> matieres = [];
  bool chargement = true;
  @override
  void initState() { super.initState(); _charger(); }
  Future<void> _charger() async {
    try {
      final p = await SharedPreferences.getInstance();
      final brut = p.getString('notes_campus_elite');
      final liste = brut == null ? [Matiere('Java', 14, 3), Matiere('Réseaux', 12, 4), Matiere('Web', 16, 2)]
        : (jsonDecode(brut) as List).map((e) => Matiere.fromJson(Map<String, dynamic>.from(e as Map))).toList();
      if (mounted) setState(() { matieres = liste; chargement = false; });
    } catch (_) { if (mounted) setState(() => chargement = false); _message('Impossible de charger les notes.'); }
  }
  Future<void> _sauver() async {
    try {
      final p = await SharedPreferences.getInstance();
      final ok = await p.setString('notes_campus_elite', jsonEncode(matieres.map((e) => e.toJson()).toList()));
      if (!ok) _message('La sauvegarde a échoué.');
    } catch (_) { _message('La sauvegarde a échoué.'); }
  }
  void _message(String texte) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texte))); }
  double get moyenne {
    final coef = matieres.fold<double>(0, (s, m) => s + m.coef);
    return coef == 0 ? 0 : matieres.fold<double>(0, (s, m) => s + m.note * m.coef) / coef;
  }
  String get mention {
    if (matieres.isEmpty) return 'Aucune moyenne';
    if (moyenne >= 16) return 'Très bien';
    if (moyenne >= 14) return 'Bien';
    if (moyenne >= 12) return 'Assez bien';
    if (moyenne >= 10) return 'Passable';
    return 'Insuffisant';
  }
  Future<void> _editer([Matiere? cible]) async {
    final nom = TextEditingController(text: cible?.nom ?? '');
    final note = TextEditingController(text: cible?.note.toString() ?? '');
    final coef = TextEditingController(text: cible?.coef.toString() ?? '');
    final resultat = await showDialog<Matiere>(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, rafraichir) => AlertDialog(
      title: Text(cible == null ? 'Ajouter une matière' : 'Modifier une matière'),
      content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: nom, decoration: const InputDecoration(labelText: 'Matière')),
        TextField(controller: note, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Note sur 20')),
        TextField(controller: coef, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Coefficient')),
      ])),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
        FilledButton(onPressed: () {
          final n = double.tryParse(note.text.replaceAll(',', '.'));
          final c = double.tryParse(coef.text.replaceAll(',', '.'));
          if (nom.text.trim().isEmpty || n == null || c == null || !n.isFinite || !c.isFinite || n < 0 || n > 20 || c <= 0) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Note entre 0 et 20 et coefficient positif requis.'))); return;
          }
          Navigator.pop(ctx, Matiere(nom.text.trim(), n, c));
        }, child: const Text('Enregistrer'))],
    )));
    nom.dispose(); note.dispose(); coef.dispose();
    if (resultat == null || !mounted) return;
    setState(() {
      if (cible == null) { matieres.add(resultat); }
      else { cible.nom = resultat.nom; cible.note = resultat.note; cible.coef = resultat.coef; }
    });
    await _sauver();
  }
  Future<void> _supprimer(Matiere m) async {
    final oui = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(title: const Text('Supprimer cette matière ?'),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Annuler')),
        TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Supprimer'))]));
    if (oui == true && mounted) { setState(() => matieres.remove(m)); await _sauver(); }
  }
  @override
  Widget build(BuildContext context) => CadrePage(titre: 'Notes et moyennes',
    bouton: FloatingActionButton.extended(onPressed: () => _editer(), backgroundColor: bleuEsmt, foregroundColor: Colors.white,
      icon: const Icon(Icons.add), label: const Text('Matière')),
    corps: chargement ? const Center(child: CircularProgressIndicator()) : Column(children: [
      Card(color: Colors.white, margin: const EdgeInsets.all(16), child: Padding(padding: const EdgeInsets.all(20),
        child: Column(children: [const Text('Moyenne générale', style: TextStyle(fontSize: 18)),
          Text(matieres.isEmpty ? '— / 20' : '${moyenne.toStringAsFixed(2)} / 20',
            style: TextStyle(fontSize: 29, fontWeight: FontWeight.bold, color: moyenne >= 10 ? Colors.green : Colors.red)),
          Text(mention), Text('${matieres.length} matière(s)', style: const TextStyle(color: Colors.black54))]))),
      Expanded(child: matieres.isEmpty ? const Center(child: Text('Aucune matière ajoutée')) : ListView.builder(
        itemCount: matieres.length, itemBuilder: (ctx, i) {
          final m = matieres[i];
          return Card(color: Colors.white, margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), child: ListTile(
            title: Text(m.nom), subtitle: Text('Coefficient : ${m.coef}'),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              Text('${m.note} / 20'), IconButton(tooltip: 'Modifier', onPressed: () => _editer(m), icon: const Icon(Icons.edit, color: bleuEsmt)),
              IconButton(tooltip: 'Supprimer', onPressed: () => _supprimer(m), icon: const Icon(Icons.delete_outline, color: Colors.red)),
            ])));
        })),
    ]));
}
