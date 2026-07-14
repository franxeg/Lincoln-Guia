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
      lunes: data['lunes'] as String? ?? '',
      martes: data['martes'] as String? ?? '',
      miercoles: data['miercoles'] as String? ?? '',
      jueves: data['jueves'] as String? ?? '',
      viernes: data['viernes'] as String? ?? '',
      sabado: data['sabado'] as String? ?? '',
      domingo: data['domingo'] as String? ?? '',
    );
  }
}
