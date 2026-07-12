import 'package:flutter/material.dart';

class ApplyScreen extends StatelessWidget {
  final String opportunityId;
  final String opportunityTitle;
  final String startupName;

  const ApplyScreen({
    super.key,
    required this.opportunityId,
    required this.opportunityTitle,
    required this.startupName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Apply')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              opportunityTitle,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(startupName, style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
