import 'package:equatable/equatable.dart';

class OpportunityEntity extends Equatable {
  final String id;
  final String startupId;
  final String startupName;
  final String title;
  final String description;
  final String category;
  final String type;
  final DateTime deadline;
  final bool isOpen;
  final DateTime createdAt;
  final int applicantCount;
  final String? startupLogoUrl;

  const OpportunityEntity({
    required this.id,
    required this.startupId,
    required this.startupName,
    required this.title,
    required this.description,
    required this.category,
    required this.type,
    required this.deadline,
    required this.isOpen,
    required this.createdAt,
    required this.applicantCount,
    this.startupLogoUrl,
  });

  @override
  List<Object?> get props => [id, title, startupId, isOpen, applicantCount];
}
