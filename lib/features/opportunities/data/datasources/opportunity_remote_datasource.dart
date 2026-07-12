import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/opportunity_entity.dart';

class OpportunityRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<OpportunityEntity>> getOpportunities() {
    return _firestore
        .collection('opportunities')
        .where('isOpen', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            final data = doc.data();
            return OpportunityEntity(
              id: doc.id,
              startupId: data['startupId'] ?? '',
              startupName: data['startupName'] ?? 'ALU Startup',
              title: data['title'] ?? 'Untitled',
              description: data['description'] ?? '',
              category: data['category'] ?? 'General',
              type: data['type'] ?? 'Internship',
              deadline: (data['deadline'] as Timestamp).toDate(),
              isOpen: data['isOpen'] ?? true,
              createdAt: (data['createdAt'] as Timestamp).toDate(),
              applicantCount: data['applicantCount'] ?? 0,
              startupLogoUrl: data['startupLogoUrl'],
            );
          }).toList();
        });
  }

  Future<void> createOpportunity(Map<String, dynamic> data) async {
    await _firestore.collection('opportunities').add(data);
  }

  Future<Map<String, dynamic>?> getOpportunityById(String id) async {
    final doc = await _firestore.collection('opportunities').doc(id).get();
    return doc.data();
  }

  Future<void> updateOpportunity(String id, Map<String, dynamic> data) async {
    await _firestore.collection('opportunities').doc(id).update(data);
  }

  Future<void> deleteOpportunity(String id) async {
    await _firestore.collection('opportunities').doc(id).delete();
  }

  Future<void> incrementApplicantCount(String opportunityId) async {
    final ref = _firestore.collection('opportunities').doc(opportunityId);
    await ref.update({'applicantCount': FieldValue.increment(1)});
  }
}
