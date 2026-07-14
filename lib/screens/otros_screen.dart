import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/business.dart';
import '../widgets/background.dart';
import 'subcategory_screen.dart';

class OtrosScreen extends StatefulWidget {
  const OtrosScreen({super.key});

  @override
  State<OtrosScreen> createState() => _OtrosScreenState();
}

class _OtrosScreenState extends State<OtrosScreen> {
  final FirebaseService _service = FirebaseService();
  Map<String, List<Business>> _groups = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await _service.getBusinesses('rubros');
    final groups = <String, List<Business>>{};
    for (final item in items) {
      final key = item.pagina ?? item.rubro;
      if (key.isEmpty) continue;
      groups.putIfAbsent(key, () => []).add(item);
    }
    if (mounted) setState(() { _groups = groups; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    Widget listContent;
    if (_groups.isEmpty) {
      listContent = const Center(child: Text('Sin datos'));
    } else {
      listContent = ListView(
        padding: const EdgeInsets.all(12),
        children: _groups.entries.map((e) => Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.brown.shade400,
              child: Text(e.key.isNotEmpty ? e.key.substring(0, 1).toUpperCase() : '?',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            title: Text(e.key, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SubcategoryScreen(rubro: e.key)),
            ),
          ),
        )).toList(),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Otros rubros'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : BgContainer(
              imageAsset: 'assets/Parque.jpg',
              child: listContent,
            ),
    );
  }
}
