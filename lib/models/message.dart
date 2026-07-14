class AppMessage {
  final String msj;
  final String amplia;

  AppMessage({required this.msj, required this.amplia});

  factory AppMessage.fromFirestore(Map<String, dynamic> data) {
    return AppMessage(
      msj: data['msj'] as String? ?? '',
      amplia: data['amplia'] as String? ?? '',
    );
  }
}
