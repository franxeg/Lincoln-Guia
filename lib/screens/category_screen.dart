import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/business.dart';
import '../widgets/background.dart';
import 'detail_screen.dart';

const _cardColor = Color.fromARGB(200, 255, 255, 255);

class CategoryScreen extends StatefulWidget {
  final String collectionName;
  final String title;
  final String backgroundImage;

  const CategoryScreen({
    super.key,
    required this.collectionName,
    required this.title,
    this.backgroundImage = '',
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final FirebaseService _service = FirebaseService();
  List<Business> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await _service.getBusinesses(widget.collectionName);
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
                      subtitle: Text(item.rubro),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DetailScreen(business: item)),
                      ),
                    ),
                  );
                },
              );

    if (widget.backgroundImage.isNotEmpty) {
      body = BgContainer(imageAsset: widget.backgroundImage, child: body);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: body,
    );
  }
}
