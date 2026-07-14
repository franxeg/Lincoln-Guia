class Business {
  final String id;
  final String nombre;
  final String direccion;
  final String telefono;
  final String rubro;
  final int idInt;
  final String? insta;
  final String? pagina;

  Business({
    required this.id,
    required this.nombre,
    required this.direccion,
    required this.telefono,
    required this.rubro,
    required this.idInt,
    this.insta,
    this.pagina,
  });

  factory Business.fromFirestore(String docId, Map<String, dynamic> data) {
    return Business(
      id: docId,
      nombre: data['nombre'] as String? ?? '',
      direccion: data['direccion'] as String? ?? '',
      telefono: data['telefono'] as String? ?? '',
      rubro: data['rubro'] as String? ?? '',
      idInt: data['id'] as int? ?? 0,
      insta: data['insta'] as String?,
      pagina: data['pagina'] as String?,
    );
  }
}
