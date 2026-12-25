import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'pricing.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyCkiWNV_PdYcAtFvarq_HZK-KVJyJGJAs4',
      appId: '1:367478867670:android:15a2420e15a49e0f952b77',
      messagingSenderId: '367478867670',
      projectId: 'jaytayer-v1',
      storageBucket: 'jaytayer-v1.firebasestorage.app',
    ),
  );
  runApp(const JaytayerApp());
}

const brandPurple = Color(0xFF6D28D9);
const ink = Color(0xFF191919);

class JaytayerApp extends StatelessWidget {
  const JaytayerApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'JAYTAYER – Bip Bip',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: brandPurple),
      scaffoldBackgroundColor: const Color(0xFFF8F7FC),
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFF8F7FC), foregroundColor: ink, elevation: 0),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      ),
    ),
    home: const RoleSelectionScreen(),
  );
}

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: ListView(padding: const EdgeInsets.all(24), children: [
      const SizedBox(height: 12),
      Container(height: 180, decoration: BoxDecoration(color: brandPurple.withValues(alpha: .08), borderRadius: BorderRadius.circular(24)), child: const Center(child: Icon(Icons.delivery_dining, size: 112, color: brandPurple))),
      const SizedBox(height: 20),
      const Text('JAYTAYER', textAlign: TextAlign.center, style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: 1.5, color: ink)),
      const Text('Bip Bip • La livraison rapide à Oujda', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 32),
      const Text('Bienvenue !', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), const Text('Choisissez votre espace pour commencer.'), const SizedBox(height: 20),
      _RoleCard(icon: Icons.person_pin_circle_outlined, title: 'Je suis client', subtitle: 'Créer et suivre une livraison', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerScreen()))),
      const SizedBox(height: 12),
      _RoleCard(icon: Icons.delivery_dining, title: 'Je suis chauffeur', subtitle: 'Voir mes courses et mes gains', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DriverScreen()))),
      const SizedBox(height: 18),
      const Text('Prototype : les commandes, comptes et positions GPS ne sont pas encore connectés à un serveur.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black54)),
    ])),
  );
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon; final String title; final String subtitle; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
    elevation: 0, color: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      leading: CircleAvatar(backgroundColor: brandPurple.withValues(alpha: .10), foregroundColor: brandPurple, child: Icon(icon)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16), onTap: onTap),
  );
}

class CustomerScreen extends StatefulWidget {
  const CustomerScreen({super.key});
  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}
class _CustomerScreenState extends State<CustomerScreen> {
  final _pickup = TextEditingController(text: 'Oujda – Adresse de collecte');
  final _destination = TextEditingController(text: 'Oujda – Adresse de livraison');
  final _pricing = const JaytayerPricing();
  double _distance = 5;
  String _type = 'Colis';
  @override
  void dispose() { _pickup.dispose(); _destination.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final quote = _pricing.calculate(_distance);
    return Scaffold(appBar: AppBar(title: const Text('Nouvelle livraison')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const _SectionTitle('Où livrer ?'),
        TextField(controller: _pickup, decoration: const InputDecoration(labelText: 'Adresse de départ', prefixIcon: Icon(Icons.trip_origin))),
        const SizedBox(height: 12),
        TextField(controller: _destination, decoration: const InputDecoration(labelText: 'Adresse de destination', prefixIcon: Icon(Icons.location_on_outlined))),
        const SizedBox(height: 22), const _SectionTitle('Type de livraison'),
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(label: const Text('Colis'), selected: _type == 'Colis', onSelected: (_) => setState(() => _type = 'Colis')),
            ChoiceChip(label: const Text('Documents'), selected: _type == 'Documents', onSelected: (_) => setState(() => _type = 'Documents')),
            ChoiceChip(label: const Text('Achats'), selected: _type == 'Achats', onSelected: (_) => setState(() => _type = 'Achats')),
            ChoiceChip(label: const Text('Repas'), selected: _type == 'Repas', onSelected: (_) => setState(() => _type = 'Repas')),
          ],
        ),
        const SizedBox(height: 22), const _SectionTitle('Distance estimée'),
        Text('${_distance.toStringAsFixed(1)} km', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: brandPurple)),
        Slider(value: _distance, min: 1, max: 30, divisions: 58, label: '${_distance.toStringAsFixed(1)} km', onChanged: (v) => setState(() => _distance = v)),
        const Text('Prototype : distance simulée. Le calcul GPS routier sera connecté ensuite.', style: TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(height: 18),
        Card(elevation: 0, color: brandPurple.withValues(alpha: .07), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Estimation de votre livraison', style: TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 12),
            _MoneyRow('Prix à payer', quote.customerTotalDh, bold: true),
            _MoneyRow('Commission JAYTAYER (20 %)', quote.platformCommissionDh),
            _MoneyRow('Part chauffeur (80 %)', quote.driverEarningDh),
            const Divider(height: 24),
            const Row(children: [Icon(Icons.payments_outlined, color: brandPurple), SizedBox(width: 8), Text('Paiement en espèces')]),
          ]))),
        const SizedBox(height: 16),
        FilledButton.icon(onPressed: () => showDialog<void>(context: context, builder: (context) => AlertDialog(
          title: const Text('Prototype de commande'),
          content: const Text('Le devis est calculé, mais la création de commande sera activée après connexion au backend et au GPS.'),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Compris'))],
        )), icon: const Icon(Icons.motorcycle), label: const Text('Estimer ma livraison'),
          style: FilledButton.styleFrom(backgroundColor: brandPurple, minimumSize: const Size.fromHeight(54))),
      ]));
  }
}

class DriverScreen extends StatelessWidget {
  const DriverScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Espace chauffeur')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: brandPurple, borderRadius: BorderRadius.circular(22)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.delivery_dining, color: Colors.white, size: 34), SizedBox(height: 12),
          Text('Bonjour, chauffeur !', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          Text('Votre espace JAYTAYER', style: TextStyle(color: Colors.white70)),
        ])),
      const SizedBox(height: 18), const _SectionTitle('Votre activité'),
      const Row(children: [Expanded(child: _DriverStat(title: 'Courses', value: '0', icon: Icons.route)), SizedBox(width: 12), Expanded(child: _DriverStat(title: 'Gains', value: '0 DH', icon: Icons.account_balance_wallet_outlined))]),
      const SizedBox(height: 20), const _SectionTitle('Avant de commencer'),
      const ListTile(leading: Icon(Icons.badge_outlined), title: Text('Compléter mon profil'), subtitle: Text('Identité et coordonnées')),
      const ListTile(leading: Icon(Icons.description_outlined), title: Text('Ajouter mes documents'), subtitle: Text('Permis, carte grise et assurance')),
      const ListTile(leading: Icon(Icons.verified_user_outlined), title: Text('Validation administrative'), subtitle: Text('Les courses seront accessibles après approbation')),
      const SizedBox(height: 12), const Text('Les comptes chauffeurs, documents et courses sont des écrans de démonstration non connectés.', style: TextStyle(fontSize: 12, color: Colors.black54)),
    ]));
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text); final String text;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)));
}
class _MoneyRow extends StatelessWidget {
  const _MoneyRow(this.label, this.amount, {this.bold = false});
  final String label; final double amount; final bool bold;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Expanded(child: Text(label, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal))),
      Text('${amount.toStringAsFixed(2)} DH', style: TextStyle(fontWeight: FontWeight.bold, color: bold ? brandPurple : ink)),
    ]));
}
class _DriverStat extends StatelessWidget {
  const _DriverStat({required this.title, required this.value, required this.icon});
  final String title; final String value; final IconData icon;
  @override
  Widget build(BuildContext context) => Card(elevation: 0, child: Padding(padding: const EdgeInsets.all(16),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: brandPurple), const SizedBox(height: 12),
      Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text(title, style: const TextStyle(color: Colors.black54)),
    ])));
}
