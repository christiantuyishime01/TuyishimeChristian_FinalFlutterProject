import 'package:flutter/material.dart';

class OpportunityDetailScreen extends StatelessWidget {
  final String opportunityId;
  const OpportunityDetailScreen({super.key, required this.opportunityId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Opportunity Details')),
      body: Center(
        child: Text(
          'Opportunity ID: $opportunityId',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
