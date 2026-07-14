import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/business.dart';

const _cardColor = Color.fromARGB(200, 255, 255, 255);

class DetailScreen extends StatelessWidget {
  final Business business;
  const DetailScreen({super.key, required this.business});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(business.nombre),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: _cardColor,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(business.nombre, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(business.rubro, style: TextStyle(fontSize: 16, color: Colors.grey[600])),
                  const Divider(height: 24),
                  _InfoRow(Icons.location_on, business.direccion),
                  _InfoRow(Icons.phone, business.telefono),
                  if (business.insta != null && business.insta!.isNotEmpty)
                    _InfoRow(Icons.camera_alt, '@${business.insta}'),
                  if (business.pagina != null && business.pagina!.isNotEmpty)
                    _InfoRow(Icons.language, business.pagina!),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _ActionButton(
            icon: Icons.phone,
            label: 'Llamar',
            color: Colors.green,
            onTap: () => _launch('tel:${business.telefono}'),
          ),
          if (business.direccion.isNotEmpty) ...[
            const SizedBox(height: 8),
            _ActionButton(
              icon: Icons.map,
              label: 'Mapa',
              color: Colors.blue,
              onTap: () => _launch(
                'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(business.direccion)}',
              ),
            ),
          ],
          if (business.insta != null && business.insta!.isNotEmpty) ...[
            const SizedBox(height: 8),
            _ActionButton(
              icon: Icons.camera_alt,
              label: 'Instagram',
              color: const Color(0xFFE1306C),
              onTap: () => _launch('https://instagram.com/${business.insta}'),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _ActionButton({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 18),
        label: Text(label, style: const TextStyle(fontSize: 15)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
