/* import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'meal_log.dart';

class AddPastMealsScreen extends StatelessWidget {
  const AddPastMealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const YearSelectionScreen();
  }
}

// Year Selection Screen
class YearSelectionScreen extends StatelessWidget {
  const YearSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentYear = DateTime.now().year;
    final years = List.generate(
      currentYear - 2024, 
      (i) => 2025 + i,
    ); // 2025 to current year

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Select Year'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: years.length,
        itemBuilder: (context, index) {
          final year = years[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MonthSelectionScreen(year: year),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[200]!),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.deepOrange[50],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.calendar_today,
                          color: Colors.deepOrange[700],
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        year.toString(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.chevron_right, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Month Selection Screen
class MonthSelectionScreen extends StatelessWidget {
  final int year;
  const MonthSelectionScreen({super.key, required this.year});

  @override
  Widget build(BuildContext context) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Select Month - $year'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: months.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DateChecklistScreen(
                        year: year,
                        month: index + 1,
                        monthName: months[index],
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[200]!),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Text(
                        months[index],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.chevron_right, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Date Checklist Screen
class DateChecklistScreen extends StatefulWidget {
  final int year;
  final int month;
  final String monthName;

  const DateChecklistScreen({
    super.key,
    required this.year,
    required this.month,
    required this.monthName,
  });

  @override
  State<DateChecklistScreen> createState() => _DateChecklistScreenState();
}

class _DateChecklistScreenState extends State<DateChecklistScreen> {
  late Box<MealLog> mealBox;
  final Map<String, bool> meals = {};

  @override
  void initState() {
    super.initState();
    mealBox = Hive.box<MealLog>('meals');
    _loadExistingMeals();
  }

  void _loadExistingMeals() {
    // Load already logged meals for this month
    for (final meal in mealBox.values) {
      if (meal.time.year == widget.year && meal.time.month == widget.month) {
        final day = meal.time.day;
        final mealType = meal.type.toLowerCase();
        meals['$day-$mealType'] = true;
      }
    }
  }

  int get daysInMonth {
    return DateTime(widget.year, widget.month + 1, 0).day;
  }

  void _toggleMeal(int day, String mealType) {
    setState(() {
      final key = '$day-$mealType';
      meals[key] = !(meals[key] ?? false);
    });
  }

  Future<void> _saveMeals() async {
    // Remove all existing meals for this month
    final mealsToDelete = <int>[];
    for (int i = 0; i < mealBox.length; i++) {
      final meal = mealBox.getAt(i)!;
      if (meal.time.year == widget.year && meal.time.month == widget.month) {
        mealsToDelete.add(i);
      }
    }
    for (final index in mealsToDelete.reversed) {
      await mealBox.deleteAt(index);
    }

    // Add checked meals
    int savedCount = 0;
    for (int day = 1; day <= daysInMonth; day++) {
      final hasLunch = meals['$day-lunch'] ?? false;
      final hasDinner = meals['$day-dinner'] ?? false;

      final mealTime = DateTime(widget.year, widget.month, day, 12);

      if (hasLunch) {
        await mealBox.add(MealLog(type: 'Lunch', time: mealTime));
        savedCount++;
      }
      if (hasDinner) {
        await mealBox.add(MealLog(
          type: 'Dinner',
          time: mealTime.add(const Duration(hours: 7)),
        ));
        savedCount++;
      }
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved $savedCount meals for ${widget.monthName} ${widget.year}'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );

    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('${widget.monthName} ${widget.year}'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Column(
                    children: [
                      // Header
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Date',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Center(
                                child: Text(
                                  '☀️',
                                  style: TextStyle(fontSize: 22),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Center(
                                child: Text(
                                  '🌙',
                                  style: TextStyle(fontSize: 22),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      // Date rows
                      ...List.generate(daysInMonth, (index) {
                        final day = index + 1;
                        final dateStr = '${day.toString().padLeft(2, '0')}/${widget.month.toString().padLeft(2, '0')}/${widget.year}';
                        final hasLunch = meals['$day-lunch'] ?? false;
                        final hasDinner = meals['$day-dinner'] ?? false;

                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      dateStr,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 60,
                                    child: Center(
                                      child: Checkbox(
                                        value: hasLunch,
                                        onChanged: (_) => _toggleMeal(day, 'lunch'),
                                        activeColor: Colors.green,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 60,
                                    child: Center(
                                      child: Checkbox(
                                        value: hasDinner,
                                        onChanged: (_) => _toggleMeal(day, 'dinner'),
                                        activeColor: Colors.green,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (day < daysInMonth) const Divider(height: 1),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Save button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[200]!)),
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _saveMeals,
                  icon: const Icon(Icons.save),
                  label: const Text('Save Meals'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.deepOrange,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
} */


import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'meal_log.dart';

// Year Selection Screen - now accepts a pre-selected year
class YearSelectionScreen extends StatelessWidget {
  final int? year; // Optional - if provided, skip to month selection
  
  const YearSelectionScreen({super.key, this.year});

  @override
  Widget build(BuildContext context) {
    // If year is provided, go directly to month selection
    if (year != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => MonthSelectionScreen(year: year!),
          ),
        );
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Otherwise show year selection (for future use if needed)
    final currentYear = DateTime.now().year;
    final years = List.generate(currentYear - 2024, (i) => 2025 + i);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Select Year'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: years.length,
        itemBuilder: (context, index) {
          final year = years[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MonthSelectionScreen(year: year),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[200]!),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.deepOrange[50],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.calendar_today,
                          color: Colors.deepOrange[700],
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        year.toString(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.chevron_right, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Month Selection Screen
class MonthSelectionScreen extends StatelessWidget {
  final int year;
  const MonthSelectionScreen({super.key, required this.year});

  @override
  Widget build(BuildContext context) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Select Month - $year'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: months.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DateChecklistScreen(
                        year: year,
                        month: index + 1,
                        monthName: months[index],
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[200]!),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Text(
                        months[index],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.chevron_right, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Date Checklist Screen
class DateChecklistScreen extends StatefulWidget {
  final int year;
  final int month;
  final String monthName;

  const DateChecklistScreen({
    super.key,
    required this.year,
    required this.month,
    required this.monthName,
  });

  @override
  State<DateChecklistScreen> createState() => _DateChecklistScreenState();
}

class _DateChecklistScreenState extends State<DateChecklistScreen> {
  late Box<MealLog> mealBox;
  final Map<String, bool> meals = {};

  @override
  void initState() {
    super.initState();
    mealBox = Hive.box<MealLog>('meals');
    _loadExistingMeals();
  }

  void _loadExistingMeals() {
    for (final meal in mealBox.values) {
      if (meal.time.year == widget.year && meal.time.month == widget.month) {
        final day = meal.time.day;
        final mealType = meal.type.toLowerCase();
        meals['$day-$mealType'] = true;
      }
    }
  }

  int get daysInMonth {
    return DateTime(widget.year, widget.month + 1, 0).day;
  }

  void _toggleMeal(int day, String mealType) {
    setState(() {
      final key = '$day-$mealType';
      meals[key] = !(meals[key] ?? false);
    });
  }

  Future<void> _saveMeals() async {
    final mealsToDelete = <int>[];
    for (int i = 0; i < mealBox.length; i++) {
      final meal = mealBox.getAt(i)!;
      if (meal.time.year == widget.year && meal.time.month == widget.month) {
        mealsToDelete.add(i);
      }
    }
    for (final index in mealsToDelete.reversed) {
      await mealBox.deleteAt(index);
    }

    int savedCount = 0;
    for (int day = 1; day <= daysInMonth; day++) {
      final hasLunch = meals['$day-lunch'] ?? false;
      final hasDinner = meals['$day-dinner'] ?? false;

      final mealTime = DateTime(widget.year, widget.month, day, 12);

      if (hasLunch) {
        await mealBox.add(MealLog(type: 'Lunch', time: mealTime));
        savedCount++;
      }
      if (hasDinner) {
        await mealBox.add(MealLog(
          type: 'Dinner',
          time: mealTime.add(const Duration(hours: 7)),
        ));
        savedCount++;
      }
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved $savedCount meals for ${widget.monthName} ${widget.year}'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );

    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('${widget.monthName} ${widget.year}'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Date',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Center(
                                child: Text(
                                  '☀️',
                                  style: TextStyle(fontSize: 22),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              child: Center(
                                child: Text(
                                  '🌙',
                                  style: TextStyle(fontSize: 22),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      ...List.generate(daysInMonth, (index) {
                        final day = index + 1;
                        final dateStr = '${day.toString().padLeft(2, '0')}/${widget.month.toString().padLeft(2, '0')}/${widget.year}';
                        final hasLunch = meals['$day-lunch'] ?? false;
                        final hasDinner = meals['$day-dinner'] ?? false;

                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      dateStr,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 60,
                                    child: Center(
                                      child: Checkbox(
                                        value: hasLunch,
                                        onChanged: (_) => _toggleMeal(day, 'lunch'),
                                        activeColor: Colors.green,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 60,
                                    child: Center(
                                      child: Checkbox(
                                        value: hasDinner,
                                        onChanged: (_) => _toggleMeal(day, 'dinner'),
                                        activeColor: Colors.green,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (day < daysInMonth) const Divider(height: 1),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[200]!)),
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _saveMeals,
                  icon: const Icon(Icons.save),
                  label: const Text('Save Meals'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.deepOrange,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}