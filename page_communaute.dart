import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';
import '../widgets/cadre_page.dart';
class Post {
  final String auteur, texte, date;
  int likes; bool aime;
  Post(this.auteur, this.texte, {this.date = '', this.likes = 0, this.aime = false});
  Map<String, dynamic> toJson() => {'auteur': auteur, 'texte': texte, 'date': date, 'likes': likes, 'aime': aime};
  factory Post.fromJson(Map<String, dynamic> j) => Post(j['auteur'] as String, j['texte'] as String,
    date: j['date'] as String? ?? '', likes: j['likes'] as int? ?? 0, aime: j['aime'] as bool? ?? false);
}
class PageCommunaute extends StatefulWidget {
  const PageCommunaute({super.key});
  @override
  State<PageCommunaute> createState() => _PageCommunauteState();
}
class _PageCommunauteState extends State<PageCommunaute> {
  List<Post> posts = [];
  @override
  void initState() { super.initState(); _charger(); }
  Future<void> _charger() async {
    final p = await SharedPreferences.getInstance();
    final brut = p.getString('communaute_posts');
    try {
      final liste = brut == null ? [Post('Awa', "Quelqu'un a le corrigé du TD de Java ?", likes: 4),
        Post('Moussa', 'Groupe de révision réseaux demain à 16h.', likes: 7),
        Post('Fatou', 'Je cherche un binôme pour le projet mobile.', likes: 2)]
        : (jsonDecode(brut) as List).map((e) => Post.fromJson(Map<String, dynamic>.from(e as Map))).toList();
      if (mounted) setState(() => posts = liste);
    } catch (_) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Impossible de charger les publications.'))); }
  }
  Future<void> _sauver() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('communaute_posts', jsonEncode(posts.map((e) => e.toJson()).toList()));
  }
  Future<void> _publier() async {
    final texte = TextEditingController();
    final message = await showDialog<String>(context: context, builder: (ctx) => AlertDialog(title: const Text('Nouveau message'),
      content: TextField(controller: texte, maxLines: 3, decoration: const InputDecoration(hintText: 'Écris ton message...')),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
        TextButton(onPressed: () => Navigator.pop(ctx, texte.text.trim()), child: const Text('Publier'))]));
    texte.dispose();
    if (message == null || message.isEmpty || !mounted) return;
    final d = DateTime.now();
    setState(() => posts.insert(0, Post('Moi', message, date: '${d.day}/${d.month}/${d.year} ${d.hour}:${d.minute.toString().padLeft(2, '0')}')));
    await _sauver();
  }
  @override
  Widget build(BuildContext context) => CadrePage(titre: 'Communauté',
    bouton: FloatingActionButton(onPressed: _publier, backgroundColor: bleuEsmt, foregroundColor: Colors.white, child: const Icon(Icons.edit)),
    corps: ListView.builder(padding: const EdgeInsets.all(12), itemCount: posts.length, itemBuilder: (ctx, i) {
      final p = posts[i];
      return Card(color: Colors.white, child: ListTile(
        leading: CircleAvatar(backgroundColor: const Color(0xFFEBDDFA), child: Text(p.auteur[0])),
        title: Text(p.auteur), subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(p.texte), if (p.date.isNotEmpty) Text(p.date, style: const TextStyle(fontSize: 11))]),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          Text('${p.likes}'), IconButton(icon: Icon(p.aime ? Icons.favorite : Icons.favorite_border, color: p.aime ? Colors.red : null),
            onPressed: () { setState(() { p.aime = !p.aime; p.likes += p.aime ? 1 : -1; }); _sauver(); }),
          if (p.auteur == 'Moi') IconButton(icon: const Icon(Icons.delete_outline), onPressed: () {
            setState(() => posts.remove(p)); _sauver();
          }),
        ])));
    }));
}
