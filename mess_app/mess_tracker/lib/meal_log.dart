import 'package:hive/hive.dart';

part 'meal_log.g.dart';

@HiveType(typeId: 0)
class MealLog extends HiveObject {
  @HiveField(0)
  final String type;

  @HiveField(1)
  final DateTime time;

  MealLog({
    required this.type,
    required this.time,
  });
}