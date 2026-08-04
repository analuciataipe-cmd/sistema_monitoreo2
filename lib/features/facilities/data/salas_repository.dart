import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/firestore_paths.dart';
import '../domain/sala.dart';

class SalasRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Sala>> salasStream({required String pabellonId}) {
    return _firestore
        .collection(FirestorePaths.salas)
        .where('pabellonId', isEqualTo: pabellonId)
        .orderBy('orden')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Sala.fromFirestore(doc.id, doc.data()))
              .toList(),
        );
  }
}
