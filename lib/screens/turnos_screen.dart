import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/turnos.dart';

class TurnosScreen extends StatefulWidget {
  const TurnosScreen({super.key});

  @override
  State<TurnosScreen> createState() => _TurnosScreenState();
}

class _TurnosScreenState extends State<TurnosScreen> {
  final FirebaseService _service = FirebaseService();
  Turnos? _turnos;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final t = await _service.getTurnos();
    if (mounted) setState(() { _turnos = t; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmacias de turno'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _turnos == null
              ? const Center(child: Text('Sin datos'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _DayCard('Lunes', _turnos!.lunes, const Color(0xFFE53935)),
                    _DayCard('Martes', _turnos!.martes, const Color(0xFF1E88E5)),
                    _DayCard('Miércoles', _turnos!.miercoles, const Color(0xFF43A047)),
                    _DayCard('Jueves', _turnos!.jueves, const Color(0xFFFDD835), darkText: true),
                    _DayCard('Viernes', _turnos!.viernes, const Color(0xFF8E24AA)),
                    _DayCard('Sábado', _turnos!.sabado, const Color(0xFFFB8C00)),
                    _DayCard('Domingo', _turnos!.domingo, const Color(0xFFE53935)),
                  ],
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
      elevation: isToday ? 4 : 1,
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
