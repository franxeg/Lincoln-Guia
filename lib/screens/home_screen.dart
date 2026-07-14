import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/message.dart';
import '../widgets/background.dart';
import '../widgets/banner_ad_widget.dart';
import 'category_screen.dart';
import 'pharmacies_screen.dart';
import 'otros_screen.dart';
import 'about_screen.dart';

const _cardColor = Color.fromARGB(200, 255, 255, 255);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirebaseService _service = FirebaseService();
  AppMessage? _message;

  static const _categories = [
    _Category('Farmacias', Icons.local_pharmacy, Color(0xFF43A047)),
    _Category('Hoteles', Icons.hotel, Color(0xFF1565C0)),
    _Category('Instituciones', Icons.account_balance, Color(0xFF6A1B9A)),
    _Category('Comidas', Icons.restaurant, Color(0xFFE65100)),
    _Category('Transportes', Icons.directions_car, Color(0xFFC62828)),
    _Category('Otros', Icons.more_horiz, Color(0xFF4E342E)),
  ];

  @override
  void initState() {
    super.initState();
    _loadMessage();
  }

  Future<void> _loadMessage() async {
    final msg = await _service.getMessage();
    if (mounted) setState(() => _message = msg);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guía Lincoln'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: BgContainer(
        imageAsset: 'assets/arlequin.jpg',
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            const AdBanner(),
            const SizedBox(height: 8),
            ..._categories.map((cat) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _CategoryCard(category: cat),
            )),
            if (_message != null) ...[
              const SizedBox(height: 8),
              Card(
                color: _cardColor,
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: InkWell(
                    onTap: () => _showMessageDetail(_message!),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_message!.msj, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        if (_message!.amplia.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text('Tocar para más info',
                              style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 13)),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            Card(
              color: _cardColor,
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFF37474F),
                  child: Icon(Icons.info_outline, color: Colors.white),
                ),
                title: const Text('Sobre la app', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutScreen()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMessageDetail(AppMessage msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(msg.msj),
        content: Text(msg.amplia),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cerrar')),
        ],
      ),
    );
  }
}

class _Category {
  final String name;
  final IconData icon;
  final Color color;
  const _Category(this.name, this.icon, this.color);
}

String _backgroundAsset(String name) {
  switch (name) {
    case 'Hoteles': return 'assets/Estacion.jpg';
    case 'Instituciones': return 'assets/Iglesia.jpg';
    case 'Transportes': return 'assets/Muni.jpg';
    case 'Comidas': return 'assets/Estacion.jpg';
    default: return '';
  }
}

class _CategoryCard extends StatelessWidget {
  final _Category category;
  const _CategoryCard({required this.category});

  String get _collectionName {
    switch (category.name) {
      case 'Farmacias': return 'farmacias';
      case 'Hoteles': return 'hoteles';
      case 'Instituciones': return 'instituciones';
      case 'Comidas': return 'lincdb';
      case 'Transportes': return 'remismandados';
      case 'Otros': return 'rubros';
      default: return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: _cardColor,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: category.color,
          child: Icon(category.icon, color: Colors.white),
        ),
        title: Text(category.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          if (category.name == 'Farmacias') {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const PharmaciesScreen()));
          } else if (category.name == 'Otros') {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const OtrosScreen()));
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CategoryScreen(
                  collectionName: _collectionName,
                  title: category.name,
                  backgroundImage: _backgroundAsset(category.name),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
