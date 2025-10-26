import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import 'questionnaire_response_service.dart';

part 'questionnaire_response_service_provider.g.dart';

/// Provider for QuestionnaireResponseService
/// Depends on DioClient for network requests
@riverpod
QuestionnaireResponseService questionnaireResponseService(
  Ref ref,
) {
  final dioClient = ref.read(dioClientProvider);
  return QuestionnaireResponseService(dioClient: dioClient);
}
