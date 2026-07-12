import 'package:dartz/dartz.dart';
import '../entities/opportunity_entity.dart';

abstract class OpportunityRepository {
  Stream<List<OpportunityEntity>> getOpportunities();
  Future<Either<String, void>> createOpportunity(OpportunityEntity opportunity);
  Future<Either<String, OpportunityEntity>> getOpportunityById(String id);
  Future<Either<String, void>> updateOpportunity(OpportunityEntity opportunity);
  Future<Either<String, void>> deleteOpportunity(String id);
}
