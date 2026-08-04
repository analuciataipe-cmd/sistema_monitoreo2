import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/firestore_paths.dart';
import '../domain/pabellon.dart';

class PabellonesRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Pabellon>> pabellonesStream() {
    return _firestore
        .collection(FirestorePaths.pabellones)
        .orderBy('nombre')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Pabellon.fromFirestore(doc.id, doc.data()))
              .toList(),
        );
  }
}
