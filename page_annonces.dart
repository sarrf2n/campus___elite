import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';
const annonces = [
  (Icons.payments_outlined, 'Rappel de paiement', 'Les frais de scolarité du semestre sont à régler avant le 31 janvier.', 'Important'),
  (Icons.event_outlined, 'Dates des examens', "Le calendrier des examens est disponible à l'administration.", 'Examens'),
  (Icons.campaign_outlined, 'Note de service', "Mise à jour de l'emploi du temps pour toutes les classes.", 'Administration'),
  (Icons.school_outlined, 'Remise des bulletins', "Les bulletins seront remis après la période d'examens.", 'Scolarité'),
];
class PageAnnonces extends StatefulWidget {
  const PageAnnonces({super.key});
  @override
  State<PageAnnonces> createState() => _PageAnnoncesState();
}
class _PageAnnoncesState extends State<PageAnnonces> {
  String filtre = 'Toutes';
  @override
  Widget build(BuildContext context) => CadrePage(titre: 'Annonces', corps: Column(children: [
    SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.all(10), child: Row(children: [
      for (final t in ['Toutes', 'Important', 'Examens', 'Administration', 'Scolarité'])
        Padding(padding: const EdgeInsets.only(right: 6), child: ChoiceChip(label: Text(t), selected: filtre == t,
          onSelected: (_) => setState(() => filtre = t))),
    ])),
    Expanded(child: ListView(padding: const EdgeInsets.all(12), children: [
      for (final (icone, titre, texte, tag) in annonces)
        if (filtre == 'Toutes' || filtre == tag) Card(color: Colors.white, child: ListTile(
          leading: Icon(icone, size: 30, color: bleuEsmt), title: Text(titre, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text(texte)),
          trailing: Chip(label: Text(tag, style: const TextStyle(fontSize: 10))), isThreeLine: true)),
    ])),
  ]));
}
