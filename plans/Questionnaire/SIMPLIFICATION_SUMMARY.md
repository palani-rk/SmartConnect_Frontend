# Questionnaire Response Architecture Simplification

## Date: 2025-01-24

## Summary

Based on analysis of OpenAPI-generated DTOs vs. custom domain models, we've simplified the architecture to **use DTOs directly** throughout the application, eliminating the mapper layer.

---

## Key Changes

### ✅ What Changed

| Aspect | Before (v1.0) | After (v1.1) |
|--------|---------------|--------------|
| **Data Flow** | DTO → Mapper → Domain Model → UI | DTO → UI (direct) |
| **State Model** | `Map<String, QuestionResponse>` (custom) | `BuiltList<QuestionResponseDto>` (OpenAPI) |
| **Service Returns** | Custom domain models | OpenAPI DTOs |
| **Mapper Layer** | Required (200+ lines) | **REMOVED** ✂️ |
| **Phase 1 Time** | 3-4 hours | 1.5-2 hours ⏱️ |
| **Phase 2 Time** | 3-4 hours | 2-2.5 hours ⏱️ |
| **Total Estimate** | 12-16 hours | **10-13 hours** 🎯 |

---

## Why This Change?

### 1. **Minimal Differences**
The DTO and domain models were 90% similar:
- Same core fields: `questionKey`, `sectionKey`, `value`
- Only difference: DTOs have extra server fields (`id`, `updatedAt`) we can ignore
- Using DTOs directly is simpler than maintaining parallel structures

### 2. **Performance**
- No transformation overhead on every read/write
- Fewer object allocations
- Direct serialization/deserialization

### 3. **Maintainability**
- Single source of truth (OpenAPI spec)
- Auto-updated when API changes (regenerate DTOs)
- Less code to maintain (no mappers)
- Easier debugging (no "did I map correctly?" questions)

### 4. **Consistency**
- Already using OpenAPI DTOs for templates (`TemplateAssignment`, `Template`, etc.)
- This approach is consistent with existing codebase patterns

---

## Implementation Details

### State Model (v1.1)

```dart
@freezed
class QuestionnaireResponseState with _$QuestionnaireResponseState {
  const factory QuestionnaireResponseState({
    required String assignmentId,
    required String channelId,

    // Using OpenAPI DTOs directly!
    required BuiltList<QuestionResponseDto> currentSectionResponses,
    required Set<String> completedSections,

    @Default(false) bool isLoading,
    String? error,
  }) = _QuestionnaireResponseState;
}

// Helper extension for convenient access
extension QuestionnaireResponseStateX on QuestionnaireResponseState {
  QuestionResponseDto? getResponse(String questionKey) {
    try {
      return currentSectionResponses.firstWhere(
        (r) => r.questionKey == questionKey,
      );
    } catch (_) {
      return null;
    }
  }

  BuiltList<QuestionResponseDto> getResponsesForSection(String sectionKey) {
    return currentSectionResponses
        .where((r) => r.sectionKey == sectionKey)
        .toBuiltList();
  }
}
```

### Service Layer (v1.1)

```dart
class QuestionnaireResponseService {
  // Returns DTOs directly - no mapping!
  Future<Map<String, SectionResponseDto>> loadResponses(...) async {
    final responses = await _sectionApi.getSectionStatus(...);
    return responses;  // Direct return
  }

  // Accepts DTOs - minimal transformation
  Future<void> saveSection({
    required BuiltList<QuestionResponseDto> questionResponses,
  }) async {
    // Simple conversion: extract fields for request DTO
    final inputDtos = questionResponses.map((dto) =>
      QuestionResponseInputDto((b) => b
        ..questionKey = dto.questionKey
        ..value = dto.responseValue  // Direct passthrough
      )
    ).toBuiltList();

    await _sectionApi.saveSectionResponses(...);
  }
}
```

---

## Tasks Removed

### Phase 1 (Foundation)
- ❌ **Task 1.3**: Create DTO Mapper Utilities (~1.5 hours)
- ❌ **Task 1.5**: Document API Endpoint Behavior (~30 min)

### Phase 2 (Service Layer)
- ❌ All DTO transformation logic (~30 min saved per method)

**Total Time Saved**: ~3 hours 🎉

---

## Tasks Updated

### Phase 1.2: Update State Model
**Before**: Use `Map<String, QuestionResponse>` (custom domain model)
**After**: Use `BuiltList<QuestionResponseDto>` (OpenAPI DTO)

### Phase 2.2: Load Responses
**Before**: Transform DTOs to domain models using mapper
**After**: Return DTOs directly

### Phase 2.3: Save Section
**Before**: Transform domain models to DTOs using mapper
**After**: Simple field extraction (QuestionResponseDto → QuestionResponseInputDto)

---

## Trade-offs

### Pros ✅
1. **Less code**: ~300 lines removed (mappers + tests)
2. **Faster development**: 3 hours saved
3. **Auto-updated**: OpenAPI regeneration keeps us in sync
4. **Simpler debugging**: One data structure to track
5. **Better performance**: No transformation overhead

### Cons ⚠️
1. **built_value syntax**: Providers use `BuiltList` instead of `List`
   - *Mitigation*: Add helper extensions for convenient access
2. **Extra fields**: DTOs have server fields we don't need
   - *Impact*: Negligible memory overhead (~20 bytes per response)
3. **Less domain separation**: API structure leaks into app
   - *Mitigation*: Extension methods provide domain-like interface

---

## Migration Notes

### If You Already Started Implementation

**No migration needed** - you haven't started yet! 🎉

### If You Need to Revert

1. Restore v1.0 of design spec (has mapper implementation)
2. Create `response_mapper.dart` as specified
3. Update service methods to use mappers
4. Add 3 hours to timeline

---

## Updated Documentation

Both design documents have been updated to v1.1:

1. **Design Spec** (`questionnaire_response_handling_design_spec.md`)
   - Updated architecture diagram
   - Removed mapper layer
   - Updated data model section
   - Added "Direct DTO Usage" design principle

2. **Implementation Plan** (`questionnaire_response_handling_implementation_plan.md`)
   - Removed Task 1.3 (DTO mappers)
   - Removed Task 1.5 (API docs)
   - Updated Phase 1: 3-4h → 1.5-2h
   - Updated Phase 2: 3-4h → 2-2.5h
   - Total: 12-16h → 10-13h
   - Updated all code examples to use DTOs directly

---

## Next Steps

1. ✅ Simplified design approved
2. ⏭️ Begin Phase 1 implementation (1.5-2 hours)
3. ⏭️ Implement service layer (2-2.5 hours)
4. ⏭️ Continue with remaining phases

**Ready to start implementation with the simplified architecture!** 🚀
