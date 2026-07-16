class Turnos {
  final String lunes;
  final String martes;
  final String miercoles;
  final String jueves;
  final String viernes;
  final String sabado;
  final String domingo;

  Turnos({
    required this.lunes,
    required this.martes,
    required this.miercoles,
    required this.jueves,
    required this.viernes,
    required this.sabado,
    required this.domingo,
  });

  factory Turnos.fromFirestore(Map<String, dynamic> data) {
    return Turnos(
      lunes: data['Lunes'] as String? ?? '',
      martes: data['Martes'] as String? ?? '',
      miercoles: data['Miercoles'] as String? ?? '',
      jueves: data['Jueves'] as String? ?? '',
      viernes: data['Viernes'] as String? ?? '',
      sabado: data['Sabado'] as String? ?? '',
      domingo: data['Domingo'] as String? ?? '',
    );
  }
}
