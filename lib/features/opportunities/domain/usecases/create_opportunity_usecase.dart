import 'package:dartz/dartz.dart';
import '../entities/opportunity_entity.dart';
import '../repositories/opportunity_repository.dart';

class CreateOpportunityUseCase {
  final OpportunityRepository repository;

  CreateOpportunityUseCase(this.repository);

  Future<Either<String, void>> call(OpportunityEntity opportunity) {
    return repository.createOpportunity(opportunity);
  }
}
