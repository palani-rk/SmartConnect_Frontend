import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/assignment/assignment.dart';
import '../../data/services/questionnaire_service.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

part 'questionnaire_provider.g.dart';

/// Provider for QuestionnaireService instance
@riverpod
QuestionnaireService questionnaireService(Ref ref) {
  final dioClient = ref.watch(dioClientProvider);
  return QuestionnaireService(dioClient: dioClient);
}

/// Provider for loading and caching TemplateAssignment data
@riverpod
class Questionnaire extends _$Questionnaire {
  @override
  Future<TemplateAssignment> build({
    required String channelId,
    required String assignmentId,
  }) async {
    final service = ref.read(questionnaireServiceProvider);
    return await service.getAssignment(
      channelId: channelId,
      assignmentId: assignmentId,
    );
  }

  /// Refresh assignment data from the API
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(questionnaireServiceProvider);
      return await service.getAssignment(
        channelId: channelId,
        assignmentId: assignmentId,
        forceRefresh: true,
      );
    });
  }
}

/// Provider for loading all assignments for a channel
@riverpod
class ChannelQuestionnaires extends _$ChannelQuestionnaires {
  @override
  Future<List<TemplateAssignment>> build({
    required String channelId,
  }) async {
    final service = ref.read(questionnaireServiceProvider);
    return await service.getChannelAssignments(
      channelId: channelId,
    );
  }

  /// Refresh assignments list from the API
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(questionnaireServiceProvider);
      return await service.getChannelAssignments(
        channelId: channelId,
        forceRefresh: true,
      );
    });
  }
}
