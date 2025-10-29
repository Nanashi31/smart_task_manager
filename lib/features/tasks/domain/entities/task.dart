import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';

@freezed
class Task with _$Task {
  const factory Task({
    int? id,
    required String title,
    required String body,
  }) = _Task;
}