import 'package:flutter/material.dart';
import 'add_past_meals_screen.dart';

class ManagePastMealsScreen extends StatelessWidget {
  final Function(int) onYearSelected;
  
  const ManagePastMealsScreen({super.key, required this.onYearSelected});

  @override
  Widget build(BuildContext context) {
    final currentYear = DateTime.now().year;
    final years = List.generate(currentYear - 2024, (i) => 2025 + i);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Manage Meals'),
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
                onTap: () => _showYearOptions(context, year),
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

  void _showYearOptions(BuildContext context, int year) {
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
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Close manage screen
                onYearSelected(year);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.edit, color: Colors.deepOrange),
              title: const Text('Edit Data'),
              subtitle: const Text('Add/modify meals'),
              onTap: () {
                Navigator.pop(context); // Close dialog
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
}