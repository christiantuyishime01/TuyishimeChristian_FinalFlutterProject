import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/opportunity_repository_impl.dart';
import '../../data/datasources/opportunity_remote_datasource.dart';
import '../../domain/entities/opportunity_entity.dart';

final opportunityRemoteDataSourceProvider =
    Provider<OpportunityRemoteDataSource>((ref) {
      return OpportunityRemoteDataSource();
    });

final opportunityRepositoryProvider = Provider<OpportunityRepositoryImpl>((
  ref,
) {
  final dataSource = ref.watch(opportunityRemoteDataSourceProvider);
  return OpportunityRepositoryImpl(dataSource);
});

final feedStreamProvider = StreamProvider<List<OpportunityEntity>>((ref) {
  final repository = ref.watch(opportunityRepositoryProvider);
  return repository.getOpportunities();
});
