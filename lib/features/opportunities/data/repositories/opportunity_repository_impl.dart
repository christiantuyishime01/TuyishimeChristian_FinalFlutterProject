import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/opportunity_entity.dart';
import '../../domain/repositories/opportunity_repository.dart';
import '../datasources/opportunity_remote_datasource.dart';

class OpportunityRepositoryImpl implements OpportunityRepository {
  final OpportunityRemoteDataSource dataSource;

  OpportunityRepositoryImpl(this.dataSource);

  @override
  Stream<List<OpportunityEntity>> getOpportunities() {
    return dataSource.getOpportunities();
  }

  @override
  Future<Either<String, void>> createOpportunity(
    OpportunityEntity opportunity,
  ) async {
    try {
      final data = {
        'startupId': opportunity.startupId,
        'startupName': opportunity.startupName,
        'title': opportunity.title,
        'description': opportunity.description,
        'category': opportunity.category,
        'type': opportunity.type,
        'deadline': Timestamp.fromDate(opportunity.deadline),
        'isOpen': opportunity.isOpen,
        'createdAt': FieldValue.serverTimestamp(),
        'applicantCount': 0,
        'startupLogoUrl': opportunity.startupLogoUrl,
      };
      await dataSource.createOpportunity(data);
      return const Right(null);
    } catch (e) {
      return Left('Failed to create opportunity: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, OpportunityEntity>> getOpportunityById(
    String id,
  ) async {
    try {
      final data = await dataSource.getOpportunityById(id);
      if (data == null) return Left('Opportunity not found');
      return Right(
        OpportunityEntity(
          id: id,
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
        ),
      );
    } catch (e) {
      return Left('Failed to get opportunity: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, void>> updateOpportunity(
    OpportunityEntity opportunity,
  ) async {
    try {
      final data = {
        'title': opportunity.title,
        'description': opportunity.description,
        'category': opportunity.category,
        'type': opportunity.type,
        'deadline': Timestamp.fromDate(opportunity.deadline),
        'isOpen': opportunity.isOpen,
        'startupLogoUrl': opportunity.startupLogoUrl,
      };
      await dataSource.updateOpportunity(opportunity.id, data);
      return const Right(null);
    } catch (e) {
      return Left('Failed to update opportunity: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, void>> deleteOpportunity(String id) async {
    try {
      await dataSource.deleteOpportunity(id);
      return const Right(null);
    } catch (e) {
      return Left('Failed to delete opportunity: ${e.toString()}');
    }
  }
}
