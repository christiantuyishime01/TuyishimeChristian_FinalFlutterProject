import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/opportunity_entity.dart';
import '../../domain/usecases/create_opportunity_usecase.dart';
import 'feed_provider.dart';

final createOpportunityUseCaseProvider = Provider<CreateOpportunityUseCase>((
  ref,
) {
  final repository = ref.watch(opportunityRepositoryProvider);
  return CreateOpportunityUseCase(repository);
});

class CreateOpportunityState {
  final bool isLoading;
  final String? error;
  final bool success;

  const CreateOpportunityState({
    this.isLoading = false,
    this.error,
    this.success = false,
  });

  CreateOpportunityState copyWith({
    bool? isLoading,
    String? error,
    bool? success,
  }) {
    return CreateOpportunityState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      success: success ?? this.success,
    );
  }

  factory CreateOpportunityState.initial() => const CreateOpportunityState();
  factory CreateOpportunityState.loading() =>
      const CreateOpportunityState(isLoading: true);
  factory CreateOpportunityState.success() =>
      const CreateOpportunityState(success: true);
  factory CreateOpportunityState.error(String message) =>
      CreateOpportunityState(error: message);
}

class CreateOpportunityNotifier extends StateNotifier<CreateOpportunityState> {
  final CreateOpportunityUseCase _useCase;

  CreateOpportunityNotifier(this._useCase)
    : super(CreateOpportunityState.initial());

  Future<void> createOpportunity(OpportunityEntity opportunity) async {
    state = CreateOpportunityState.loading();
    final result = await _useCase(opportunity);
    result.fold(
      (error) => state = CreateOpportunityState.error(error),
      (_) => state = CreateOpportunityState.success(),
    );
  }

  void reset() {
    state = CreateOpportunityState.initial();
  }
}

final createOpportunityProvider =
    StateNotifierProvider<CreateOpportunityNotifier, CreateOpportunityState>((
      ref,
    ) {
      final useCase = ref.watch(createOpportunityUseCaseProvider);
      return CreateOpportunityNotifier(useCase);
    });
