import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'meal_log.dart';
import 'notification_service.dart';
import 'location_service.dart';
// import 'manage_past_meals_screen.dart';
import 'add_past_meals_screen.dart';
import 'settings_screen.dart';
import 'background_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(MealLogAdapter());
  await Hive.openBox<MealLog>('meals');

  // Initialize Notifications
  await NotificationService.init();
  await Permission.notification.request();

  // Initialize Background Service
  await BackgroundService.initialize();

  runApp(const MessTrackerApp());
}

class MessTrackerApp extends StatelessWidget {
  const MessTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mess Tracker',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepOrange,
        brightness: Brightness.light,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Box<MealLog> mealBox;
  final Set<String> _expandedMonths = {};
  String? _openDayKey; // Track which day card is open
  int _selectedYear = DateTime.now().year;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    mealBox = Hive.box<MealLog>('meals');

    // Listen for notification actions
    NotificationBridge.stream.listen((_) {
      if (mounted) setState(() {});
    });
  }

  int get totalMeals => mealBox.length;
  int get totalAmount => totalMeals * 50;

  // Get current month total
  int get currentMonthTotal {
    final now = DateTime.now();
    return mealBox.values.where((meal) {
      return meal.time.year == now.year && meal.time.month == now.month;
    }).length * 50;
  }


@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.grey[50],
    appBar: AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      title: Text(
        _currentIndex == 0 ? 'Mess Tracker' : 'Manage Meals',
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.black87,
          fontSize: 20,
        ),
      ),
      centerTitle: true,
    ),
    drawer: _buildDrawer(),
    body: _currentIndex == 0 ? _buildHomePage() : _buildManagePage(),
    bottomNavigationBar: BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.white,
      elevation: 8,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    _currentIndex = 0;
                  });
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.home,
                      color: _currentIndex == 0
                          ? Colors.deepOrange
                          : Colors.grey,
                      size: 28,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Home',
                      style: TextStyle(
                        fontSize: 12,
                        color: _currentIndex == 0
                            ? Colors.deepOrange
                            : Colors.grey,
                        fontWeight: _currentIndex == 0
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 80), // Space for FAB
            Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    _currentIndex = 1;
                  });
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.edit_calendar,
                      color: _currentIndex == 1
                          ? Colors.deepOrange
                          : Colors.grey,
                      size: 28,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Manage',
                      style: TextStyle(
                        fontSize: 12,
                        color: _currentIndex == 1
                            ? Colors.deepOrange
                            : Colors.grey,
                        fontWeight: _currentIndex == 1
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    floatingActionButton: _selectedYear == DateTime.now().year
        ? FloatingActionButton(
            onPressed: _showAddMealOptions,
            backgroundColor: Colors.deepOrange,
            elevation: 4,
            child: const Icon(Icons.add, size: 32),
          )
        : null,
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
  );
}

Widget _buildHomePage() {
  return Column(
    children: [
      _buildSummaryCard(),
      Expanded(child: _buildMonthlyView()),
    ],
  );
}

Widget _buildManagePage() {
  final currentYear = DateTime.now().year;
  final years = List.generate(currentYear - 2024, (i) => 2025 + i);

  return ListView.builder(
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
            onTap: () => _showYearOptions(year),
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
  );
}

void _showYearOptions(int year) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('$year'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.visibility, color: Colors.blue),
            title: const Text('View Data'),
            subtitle: const Text('Show meals for this year'),
            onTap: () {
              Navigator.pop(context);
              setState(() {
                _selectedYear = year;
                _currentIndex = 0;
              });
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.edit, color: Colors.deepOrange),
            title: const Text('Edit Data'),
            subtitle: const Text('Add/modify meals'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => YearSelectionScreen(year: year),
                ),
              );
            },
          ),
        ],
      ),
    ),
  );
}

  Widget _buildSummaryCard() {
  final yearMeals = mealBox.values.where((meal) {
    return meal.time.year == _selectedYear;
  }).toList();
  
  final lunchCount = yearMeals.where((m) => m.type.toLowerCase().contains('lunch')).length;
  final dinnerCount = yearMeals.where((m) => m.type.toLowerCase().contains('dinner')).length;
  final totalMeals = lunchCount + dinnerCount;
  final totalAmount = totalMeals * 50;

  return Container(
    margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.deepOrange.shade400, Colors.deepOrange.shade600],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.deepOrange.withOpacity(0.3),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      children: [
        Text(
          _selectedYear.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Total', totalMeals.toString(), Icons.restaurant),
            _buildStatItem('Lunch', lunchCount.toString(), Icons.wb_sunny),
            _buildStatItem('Dinner', dinnerCount.toString(), Icons.nightlight_round),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '₹$totalAmount',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _buildStatItem(String label, String value, IconData icon) {
  return Column(
    children: [
      Icon(icon, color: Colors.white.withOpacity(0.9), size: 24),
      const SizedBox(height: 4),
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      Text(
        label,
        style: TextStyle(
          color: Colors.white.withOpacity(0.8),
          fontSize: 12,
        ),
      ),
    ],
  );
}

  /// Navigation drawer
Widget _buildDrawer() {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepOrange.shade400, Colors.deepOrange.shade600],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Icon(
                Icons.restaurant,
                size: 48,
                color: Colors.white,
              ),
              const SizedBox(height: 12),
              const Text(
                'Mess Tracker',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Track your meals effortlessly',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        // ListTile(
        //   leading: const Icon(Icons.settings, color: Colors.deepOrange),
        //   title: const Text('Settings'),
        //   subtitle: const Text('App preferences'),
        //   onTap: () {
        //     Navigator.pop(context);
        //     ScaffoldMessenger.of(context).showSnackBar(
        //       const SnackBar(
        //         content: Text('Settings coming soon!'),
        //         behavior: SnackBarBehavior.floating,
        //       ),
        //     );
        //   },
        // ),
        ListTile(
          leading: const Icon(Icons.settings, color: Colors.deepOrange),
          title: const Text('Settings'),
          subtitle: const Text('App preferences'),
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SettingsScreen(),
              ),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.info_outline, color: Colors.deepOrange),
          title: const Text('About'),
          onTap: () {
            Navigator.pop(context);
            _showAboutDialog();
          },
        ),
      ],
    ),
  );
}

  /// Set mess location using current GPS coordinates
  void _setMessLocation() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 20),
            Expanded(child: Text('Getting your location...')),
          ],
        ),
      ),
    );

    final position = await LocationService.getCurrentLocation();
    Navigator.pop(context); // Close loading dialog

    if (position == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to get location. Please check permissions.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final saved = await LocationService.saveMessLocation(
      position.latitude,
      position.longitude,
    );

    if (saved) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Mess location saved!\n'
            'Lat: ${position.latitude.toStringAsFixed(6)}\n'
            'Lng: ${position.longitude.toStringAsFixed(6)}',
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to save location'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  /// Show about dialog
  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About Mess Tracker'),
        content: const Text(
          'Track your mess meals automatically using location.\n\n'
          'Version 1.0.0',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  /// Monthly expandable view
  Widget _buildMonthlyView() {
  return Container(
    decoration: const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    padding: const EdgeInsets.only(top: 16),
    child: ValueListenableBuilder(
      valueListenable: mealBox.listenable(),
      builder: (context, Box<MealLog> box, _) {
        // Filter meals by selected year
        final yearMeals = box.values.where((meal) {
          return meal.time.year == _selectedYear;
        }).toList();

        if (yearMeals.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.restaurant_menu,
                  size: 64,
                  color: Colors.grey[300],
                ),
                const SizedBox(height: 16),
                Text(
                  'No meals for $_selectedYear',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          );
        }

        final monthlyData = _groupMealsByMonth(box);
        
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: monthlyData.length,
          itemBuilder: (context, index) {
            final entry = monthlyData[index];
            return _buildMonthCard(entry);
          },
        );
      },
    ),
  );
}

  /// Build expandable month card
  Widget _buildMonthCard(MonthData monthData) {
    final monthKey = '${monthData.year}-${monthData.month}';
    final isExpanded = _expandedMonths.contains(monthKey);
    final totalMeals = monthData.dailyMeals.values.fold<int>(
      0,
      (sum, day) => sum + (day.hasLunch ? 1 : 0) + (day.hasDinner ? 1 : 0),
    );
    final totalAmount = totalMeals * 50;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                if (isExpanded) {
                  _expandedMonths.remove(monthKey);
                } else {
                  _expandedMonths.add(monthKey);
                }
              });
            },
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.calendar_month,
                      color: Colors.deepOrange[700],
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${_getMonthName(monthData.month)} ${monthData.year}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$totalMeals meals • ₹$totalAmount',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: Colors.grey[600],
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) _buildMonthTable(monthData),
        ],
      ),
    );
  }

  /// Build table for a month
  Widget _buildMonthTable(MonthData monthData) {
    // final sortedDates = monthData.dailyMeals.keys.toList()..sort((a, b) => a.compareTo(b)); // Oldest to newest
    final sortedDates = monthData.dailyMeals.keys.toList()..sort((a, b) {
      // Check if this is the current month and year
      final now = DateTime.now();
      final isCurrentMonth = monthData.year == now.year && monthData.month == now.month;
      
      // If current month, reverse order (newest first)
      // Otherwise normal order (oldest first)
      return isCurrentMonth ? b.compareTo(a) : a.compareTo(b);
    });

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
      child: Column(
        children: [
          const Divider(height: 1),
          // Table header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Row(
              children: [
                const Expanded(
                  flex: 3,
                  child: Text(
                    'Date',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: Colors.black87,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Column(
                      children: [
                        const Text(
                          '☀️',
                          style: TextStyle(fontSize: 22),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Lunch',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Column(
                      children: [
                        const Text(
                          '🌙',
                          style: TextStyle(fontSize: 22),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Dinner',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Table rows
          ...sortedDates.map((date) {
            final dayData = monthData.dailyMeals[date]!;
            return _buildDayRow(date, dayData);
          }).toList(),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  /// Build a single day row with swipe-to-reveal actions
  Widget _buildDayRow(int date, DayMeals dayData) {
    final dayKey = 'day_${dayData.year}_${dayData.month}_${dayData.date}';
    final isOpen = _openDayKey == dayKey;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      child: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity! < -500) {
            // Swiped left - open
            setState(() {
              _openDayKey = dayKey;
            });
          } else if (details.primaryVelocity! > 500) {
            // Swiped right - close
            setState(() {
              _openDayKey = null;
            });
          }
        },
        onTap: () {
          // Close on tap if open
          if (isOpen) {
            setState(() {
              _openDayKey = null;
            });
          }
        },
        child: SizedBox(
          height: 54,
          child: Stack(
            children: [
              // Background with action buttons (positioned on the right)
              Positioned(
                right: 0,
                top: 2,
                bottom: 2,
                width: 130, // Fixed width to match slide distance
                child: Row(
                  children: [
                    // Edit button (icon only)
                    Expanded(
                      child: Material(
                        color: Colors.blue[500],
                        borderRadius: BorderRadius.circular(10),
                        child: InkWell(
                          onTap: () {
                            setState(() => _openDayKey = null);
                            _editDayMeals(dayData);
                          },
                          borderRadius: BorderRadius.circular(10),
                          child: const Center(
                            child: Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    // Delete button (icon only)
                    Expanded(
                      child: Material(
                        color: Colors.red[500],
                        borderRadius: BorderRadius.circular(10),
                        child: InkWell(
                          onTap: () {
                            setState(() => _openDayKey = null);
                            _confirmDeleteDay(dayData);
                          },
                          borderRadius: BorderRadius.circular(10),
                          child: const Center(
                            child: Icon(
                              Icons.delete,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Slideable foreground card
              AnimatedPositioned(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                left: 0,
                right: isOpen ? 135 : 0, // Slide exactly 130px
                top: 2,
                bottom: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[200]!, width: 1),
                    boxShadow: isOpen
                        ? [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(-2, 2),
                            ),
                          ]
                        : [],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text(
                          '${date.toString().padLeft(2, '0')}/${dayData.month.toString().padLeft(2, '0')}/${dayData.year}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: dayData.hasLunch
                              ? const Icon(Icons.check_circle,
                                  color: Colors.green, size: 24)
                              : Icon(Icons.close,
                                  color: Colors.grey[300], size: 24),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: dayData.hasDinner
                              ? const Icon(Icons.check_circle,
                                  color: Colors.green, size: 24)
                              : Icon(Icons.close,
                                  color: Colors.grey[300], size: 24),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Edit day's meals (toggle lunch/dinner)
  void _editDayMeals(DayMeals dayData) {
    bool hasLunch = dayData.hasLunch;
    bool hasDinner = dayData.hasDinner;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(
              'Edit Meals',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${dayData.date}/${dayData.month}/${dayData.year}',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),
                CheckboxListTile(
                  title: const Row(
                    children: [
                      Text('☀️', style: TextStyle(fontSize: 20)),
                      SizedBox(width: 8),
                      Text('Lunch', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  value: hasLunch,
                  onChanged: (value) {
                    setDialogState(() {
                      hasLunch = value ?? false;
                    });
                  },
                  activeColor: Colors.deepOrange,
                ),
                CheckboxListTile(
                  title: const Row(
                    children: [
                      Text('🌙', style: TextStyle(fontSize: 20)),
                      SizedBox(width: 8),
                      Text('Dinner', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  value: hasDinner,
                  onChanged: (value) {
                    setDialogState(() {
                      hasDinner = value ?? false;
                    });
                  },
                  activeColor: Colors.deepOrange,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () {
                  _updateDayMeals(dayData, hasLunch, hasDinner);
                  Navigator.pop(context);
                },
                child: const Text('Save'),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Update day's meals in Hive
  void _updateDayMeals(DayMeals dayData, bool hasLunch, bool hasDinner) {
    // Remove all meals for this day
    final mealsToDelete = <int>[];
    for (int i = 0; i < mealBox.length; i++) {
      final meal = mealBox.getAt(i)!;
      if (meal.time.year == dayData.year &&
          meal.time.month == dayData.month &&
          meal.time.day == dayData.date) {
        mealsToDelete.add(i);
      }
    }

    // Delete in reverse order
    for (final index in mealsToDelete.reversed) {
      mealBox.deleteAt(index);
    }

    // Add back based on new selection
    final mealTime = DateTime(dayData.year, dayData.month, dayData.date, 12);
    if (hasLunch) {
      mealBox.add(MealLog(type: 'Lunch', time: mealTime));
    }
    if (hasDinner) {
      mealBox.add(MealLog(type: 'Dinner', time: mealTime.add(const Duration(hours: 7))));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Meals updated'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Confirm before deleting day's meals
  void _confirmDeleteDay(DayMeals dayData) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Day\'s Meals?'),
        content: Text(
          'This will delete all meals for ${dayData.date}/${dayData.month}/${dayData.year}.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              _deleteDayMeals(dayData);
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  /// Delete all meals for a specific day
  void _deleteDayMeals(DayMeals dayData) {
    final mealsToDelete = <int>[];
    for (int i = 0; i < mealBox.length; i++) {
      final meal = mealBox.getAt(i)!;
      if (meal.time.year == dayData.year &&
          meal.time.month == dayData.month &&
          meal.time.day == dayData.date) {
        mealsToDelete.add(i);
      }
    }

    // Delete in reverse order to maintain indices
    for (final index in mealsToDelete.reversed) {
      mealBox.deleteAt(index);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Day\'s meals deleted'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Group meals by month
  List<MonthData> _groupMealsByMonth(Box<MealLog> box) {
  final Map<String, MonthData> monthMap = {};

  for (final meal in box.values) {
    // Filter by selected year - SKIP meals from other years
    if (meal.time.year != _selectedYear) continue;
    
    final year = meal.time.year;
    final month = meal.time.month;
    final day = meal.time.day;
    final key = '$year-$month';

    if (!monthMap.containsKey(key)) {
      monthMap[key] = MonthData(year: year, month: month);
    }

    final dayKey = day;
    if (!monthMap[key]!.dailyMeals.containsKey(dayKey)) {
      monthMap[key]!.dailyMeals[dayKey] = DayMeals(
        date: day,
        month: month,
        year: year,
      );
    }

    if (meal.type.toLowerCase().contains('lunch')) {
      monthMap[key]!.dailyMeals[dayKey]!.hasLunch = true;
    } else {
      monthMap[key]!.dailyMeals[dayKey]!.hasDinner = true;
    }
  }

  final months = monthMap.values.toList()
    ..sort((a, b) {
      final aDate = DateTime(a.year, a.month);
      final bDate = DateTime(b.year, b.month);
      // return bDate.compareTo(aDate);
      return bDate.compareTo(bDate);

    });

  return months;
}

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  /// Show options to add lunch or dinner
  void _showAddMealOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                _buildOption(
                  icon: Icons.wb_sunny,
                  title: 'Add Lunch',
                  color: Colors.amber,
                  onTap: () {
                    Navigator.pop(context);
                    _addMeal('Lunch');
                  },
                ),
                _buildOption(
                  icon: Icons.nightlight_round,
                  title: 'Add Dinner',
                  color: Colors.indigo,
                  onTap: () {
                    Navigator.pop(context);
                    _addMeal('Dinner');
                  },
                ),
                const Divider(height: 1),
                _buildOption(
                  icon: Icons.notifications_outlined,
                  title: 'Test Notification',
                  color: Colors.orange,
                  onTap: () {
                    Navigator.pop(context);
                    NotificationService.showMealPrompt('Dinner');
                  },
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      ),
      onTap: onTap,
    );
  }

  /// Add a meal to the database
  void _addMeal(String type) {
    final now = DateTime.now();
    
    // Check if meal already exists for today
    final alreadyExists = mealBox.values.any((meal) {
      return meal.time.year == now.year &&
             meal.time.month == now.month &&
             meal.time.day == now.day &&
             meal.type.toLowerCase() == type.toLowerCase();
    });

    if (alreadyExists) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$type already added for today'),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    mealBox.add(MealLog(type: type, time: now));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$type added'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Show confirmation dialog to clear all records
  void _showClearDialog() {
    if (mealBox.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Records?'),
        content: Text(
          'This will delete all $totalMeals meal records. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              mealBox.clear();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All records cleared'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }
}

/// Data class for monthly grouping
class MonthData {
  final int year;
  final int month;
  final Map<int, DayMeals> dailyMeals = {};

  MonthData({required this.year, required this.month});
}

/// Data class for daily meals
class DayMeals {
  final int date;
  final int month;
  final int year;
  bool hasLunch = false;
  bool hasDinner = false;

  DayMeals({
    required this.date,
    required this.month,
    required this.year,
  });
}