import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sobre la app'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(Icons.location_city, size: 64, color: Color(0xFF1565C0)),
          const SizedBox(height: 16),
          const Text(
            'Lincoln Guía',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'v1.0.0',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const Divider(height: 40),
          _Section(
            icon: Icons.info_outline,
            title: 'Acerca de',
            children: [
              'Guía Lincoln es una aplicación que reúne información de comercios, farmacias, hoteles, instituciones, remises y más de la ciudad de Lincoln, provincia de Buenos Aires.',
            ],
          ),
          _Section(
            icon: Icons.source,
            title: 'Fuente de datos',
            children: [
              'Los datos fueron recopilados de fuentes públicas y relevamiento propio. Si encontrás algún error o querés agregar un comercio, contactanos.',
            ],
          ),
          _Section(
            icon: Icons.developer_mode,
            title: 'Desarrollado por',
            children: [
              'Jupiter_tec',
              'Franco Gonzalez',
              'Lincoln, Buenos Aires',
            ],
          ),
          _Section(
            icon: Icons.mail_outline,
            title: 'Contacto',
            children: [
              'jupitertecnologias@gmail.com',
            ],
          ),
          _Section(
            icon: Icons.chat,
            title: 'WhatsApp',
            children: [
              '2355-554004',
            ],
            onChildTap: (text) async {
              final clean = text.replaceAll(RegExp(r'[^\d]'), '');
              final uri = Uri.parse('https://wa.me/54$clean');
              if (await canLaunchUrl(uri)) await launchUrl(uri);
            },
          ),
          const SizedBox(height: 12),
          Card(
            color: const Color.fromARGB(200, 255, 255, 255),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF37474F),
                child: Icon(Icons.privacy_tip, color: Colors.white),
              ),
              title: const Text('Política de privacidad', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              trailing: const Icon(Icons.open_in_new),
              onTap: () async {
                final uri = Uri.parse('https://raw.githubusercontent.com/franxeg/guia-lincoln/main/PRIVACY.md');
                if (await canLaunchUrl(uri)) await launchUrl(uri);
              },
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              '© ${DateTime.now().year} Jupiter_tec - Todos los derechos reservados',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> children;
  final void Function(String)? onChildTap;

  const _Section({required this.icon, required this.title, required this.children, this.onChildTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children.map((t) {
                final child = Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(t, style: const TextStyle(fontSize: 14, height: 1.4)),
                );
                if (onChildTap != null) {
                  return InkWell(
                    onTap: () => onChildTap!(t),
                    child: child,
                  );
                }
                return child;
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
