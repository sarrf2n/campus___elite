import 'package:flutter/material.dart';
import '../theme.dart';
class PageDemarrage extends StatefulWidget {
  const PageDemarrage({super.key});
  @override
  State<PageDemarrage> createState() => _PageDemarrageState();
}
class _PageDemarrageState extends State<PageDemarrage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/accueil');
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: bleuEsmt,
    body: SafeArea(child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(padding: const EdgeInsets.all(25), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
        child: const Icon(Icons.school, size: 64, color: bleuEsmt)),
      const SizedBox(height: 28),
      const Text('CAMPUS ÉLITE', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold, letterSpacing: 2)),
      const SizedBox(height: 12),
      const Text('Votre campus, tous vos services', style: TextStyle(color: Colors.white70, fontSize: 16)),
      const SizedBox(height: 45),
      const CircularProgressIndicator(color: Colors.white),
    ]))),
  );
}
