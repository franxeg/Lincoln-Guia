import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/business.dart';
import '../models/turnos.dart';
import '../widgets/background.dart';
import 'detail_screen.dart';

const _cardColor = Color.fromARGB(200, 255, 255, 255);

class PharmaciesScreen extends StatefulWidget {
  const PharmaciesScreen({super.key});

  @override
  State<PharmaciesScreen> createState() => _PharmaciesScreenState();
}

class _PharmaciesScreenState extends State<PharmaciesScreen> {
  final FirebaseService _service = FirebaseService();
  Turnos? _turnos;
  List<Business> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final results = await Future.wait([
      _service.getTurnos(),
      _service.getBusinesses('farmacias'),
    ]);
    if (mounted) {
      setState(() {
        _turnos = results[0] as Turnos?;
        _items = results[1] as List<Business>;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmacias'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : BgContainer(
              imageAsset: 'assets/Dron.jpg',
              child: ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  if (_turnos != null) ...[
                    const Text('Farmacias de turno',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 8),
                    _DayCard('Lunes', _turnos!.lunes, const Color(0xFFE53935)),
                    _DayCard('Martes', _turnos!.martes, const Color(0xFF1E88E5)),
                    _DayCard('Miércoles', _turnos!.miercoles, const Color(0xFF43A047)),
                    _DayCard('Jueves', _turnos!.jueves, const Color(0xFFFDD835), darkText: true),
                    _DayCard('Viernes', _turnos!.viernes, const Color(0xFF8E24AA)),
                    _DayCard('Sábado', _turnos!.sabado, const Color(0xFFFB8C00)),
                    _DayCard('Domingo', _turnos!.domingo, const Color(0xFFE53935)),
                    const Divider(height: 32, color: Colors.white24),
                    const Text('Todas las farmacias',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 8),
                  ],
                  ..._items.map((item) => Card(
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
                  )),
                ],
              ),
            ),
    );
  }
}

class _DayCard extends StatelessWidget {
  final String day;
  final String pharmacy;
  final Color color;
  final bool darkText;

  const _DayCard(this.day, this.pharmacy, this.color, {this.darkText = false});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final todayNames = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'];
    final isToday = todayNames[now.weekday - 1] == day;

    return Card(
                    color: _cardColor,
                    elevation: isToday ? 4 : 1,
                    margin: const EdgeInsets.only(bottom: 8),
      child: Container(
        decoration: isToday
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color, width: 2),
              )
            : null,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: color,
            child: Text(day.substring(0, 2), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          title: Text(
            pharmacy,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          subtitle: isToday ? const Text('Hoy', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)) : null,
          trailing: isToday ? const Icon(Icons.star, color: Colors.amber) : null,
        ),
      ),
    );
  }
}
