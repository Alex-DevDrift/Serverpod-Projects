/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:habit_tracker_client/src/protocol/protocol.dart' as _i6c3nkst;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'check_in.dart' as _if7ha0eo;
import 'habit.dart' as _ico243dm;

abstract class HabitStreakSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HabitStreakSummary._({
    required this.habit,
    required this.doneToday,
    required this.currentStreak,
    required this.bestStreak,
    required this.recentDays,
  });

  factory HabitStreakSummary({
    required _ico243dm.Habit habit,
    required bool doneToday,
    required int currentStreak,
    required int bestStreak,
    required List<_if7ha0eo.CheckIn> recentDays,
  }) = _HabitStreakSummaryImpl;

  factory HabitStreakSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return HabitStreakSummary(
      habit: _i6c3nkst.Protocol().deserialize<_ico243dm.Habit>(
        jsonSerialization['habit'],
      ),
      doneToday: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['doneToday'],
      ),
      currentStreak: jsonSerialization['currentStreak'] as int,
      bestStreak: jsonSerialization['bestStreak'] as int,
      recentDays: _i6c3nkst.Protocol().deserialize<List<_if7ha0eo.CheckIn>>(
        jsonSerialization['recentDays'],
      ),
    );
  }

  _ico243dm.Habit habit;

  bool doneToday;

  int currentStreak;

  int bestStreak;

  List<_if7ha0eo.CheckIn> recentDays;

  /// Returns a shallow copy of this [HabitStreakSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HabitStreakSummary copyWith({
    _ico243dm.Habit? habit,
    bool? doneToday,
    int? currentStreak,
    int? bestStreak,
    List<_if7ha0eo.CheckIn>? recentDays,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HabitStreakSummary',
      'habit': habit.toJson(),
      'doneToday': doneToday,
      'currentStreak': currentStreak,
      'bestStreak': bestStreak,
      'recentDays': recentDays.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HabitStreakSummary',
      'habit': habit.toJsonForProtocol(),
      'doneToday': doneToday,
      'currentStreak': currentStreak,
      'bestStreak': bestStreak,
      'recentDays': recentDays.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HabitStreakSummaryImpl extends HabitStreakSummary {
  _HabitStreakSummaryImpl({
    required _ico243dm.Habit habit,
    required bool doneToday,
    required int currentStreak,
    required int bestStreak,
    required List<_if7ha0eo.CheckIn> recentDays,
  }) : super._(
         habit: habit,
         doneToday: doneToday,
         currentStreak: currentStreak,
         bestStreak: bestStreak,
         recentDays: recentDays,
       );

  /// Returns a shallow copy of this [HabitStreakSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HabitStreakSummary copyWith({
    _ico243dm.Habit? habit,
    bool? doneToday,
    int? currentStreak,
    int? bestStreak,
    List<_if7ha0eo.CheckIn>? recentDays,
  }) {
    return HabitStreakSummary(
      habit: habit ?? this.habit.copyWith(),
      doneToday: doneToday ?? this.doneToday,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      recentDays:
          recentDays ?? this.recentDays.map((e0) => e0.copyWith()).toList(),
    );
  }
}
