import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/feed_provider.dart';
import '../widgets/opportunity_card.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../../core/routing/routes.dart';

class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedAsync = ref.watch(feedStreamProvider);
    final authState = ref.watch(authProvider);
    final isAdmin = authState.user?.role == 'admin';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Opportunities'),
        actions: [
          if (isAdmin)
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => context.go(AppRoutes.createOpportunity),
              tooltip: 'Post Opportunity',
            ),
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: feedAsync.when(
        loading: () => const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Loading opportunities...'),
            ],
          ),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
              const SizedBox(height: 16),
              Text(
                'Failed to load opportunities',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: TextStyle(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.refresh(feedStreamProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (opportunities) {
          if (opportunities.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No open opportunities right now',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Check back later or adjust your filters.',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                  if (isAdmin) ...[
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => context.go(AppRoutes.createOpportunity),
                      icon: const Icon(Icons.add),
                      label: const Text('Post First Opportunity'),
                    ),
                  ],
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.refresh(feedStreamProvider);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: opportunities.length,
              itemBuilder: (context, index) {
                final opp = opportunities[index];
                return OpportunityCard(
                  opportunity: opp,
                  onTap: () {
                    context.go(AppRoutes.opportunityDetailPath(opp.id));
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
