import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/business.dart';
import '../models/message.dart';
import '../models/turnos.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<AppMessage?> getMessage() async {
    final snap = await _db.collection('Mensaje').get();
    if (snap.docs.isEmpty) return null;
    return AppMessage.fromFirestore(snap.docs.first.data());
  }

  Future<List<Business>> getBusinesses(String collection) async {
    final snap = await _db.collection(collection).get();
    return snap.docs
        .map((d) => Business.fromFirestore(d.id, d.data()))
        .toList();
  }

  Future<List<Business>> getBusinessesByRubro(String rubro) async {
    final snap = await _db.collection('otros').where('pagina', isEqualTo: rubro).get();
    return snap.docs
        .map((d) => Business.fromFirestore(d.id, d.data()))
        .toList();
  }

  Future<Turnos?> getTurnos() async {
    final snap = await _db.collection('turnos').get();
    if (snap.docs.isEmpty) return null;
    return Turnos.fromFirestore(snap.docs.first.data());
  }
}
