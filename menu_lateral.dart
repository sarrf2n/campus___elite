import 'package:flutter/material.dart';
import '../menu_data.dart';
import '../theme.dart';
class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});
  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context)?.settings.name;
    return Drawer(child: ListView(padding: EdgeInsets.zero, children: [
      const DrawerHeader(decoration: BoxDecoration(gradient: LinearGradient(colors: [bleuEsmt, Color(0xFF3F5FC4)])),
        child: Align(alignment: Alignment.bottomLeft, child: Text('Campus Élite', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)))),
      for (final item in itemsMenu) ...[
        ListTile(shape: const StadiumBorder(), selected: item.route == route, selectedTileColor: bleuEsmt,
          selectedColor: Colors.white, leading: Icon(item.icone), title: Text(item.titre),
          onTap: () { Navigator.pop(context); if (item.route != route) Navigator.pushReplacementNamed(context, item.route); }),
        if (item.separateurApres) const Divider(),
      ],
    ]));
  }
}
