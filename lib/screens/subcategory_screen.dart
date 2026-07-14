import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/business.dart';
import '../widgets/background.dart';
import 'detail_screen.dart';

const _cardColor = Color.fromARGB(200, 255, 255, 255);

class SubcategoryScreen extends StatefulWidget {
  final String rubro;

  const SubcategoryScreen({super.key, required this.rubro});

  @override
  State<SubcategoryScreen> createState() => _SubcategoryScreenState();
}

class _SubcategoryScreenState extends State<SubcategoryScreen> {
  final FirebaseService _service = FirebaseService();
  List<Business> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await _service.getBusinessesByRubro(widget.rubro);
    if (mounted) setState(() { _items = items; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    Widget body = _loading
        ? const Center(child: CircularProgressIndicator())
        : _items.isEmpty
            ? const Center(child: Text('Sin datos'))
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _items.length,
                itemBuilder: (_, i) {
                  final item = _items[i];
                  return Card(
                    color: _cardColor,
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text('${item.idInt}', style: const TextStyle(fontSize: 12)),
                      ),
                      title: Text(item.nombre, style: const TextStyle(fontWeight: FontWeight.w500)),
                      subtitle: Text(item.direccion),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DetailScreen(business: item)),
                      ),
                    ),
                  );
                },
              );

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.rubro),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: BgContainer(imageAsset: 'assets/Parque.jpg', child: body),
    );
  }
}
