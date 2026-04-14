import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/schedule_provider.dart'; // Adjust path once provider is created

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Consumer<ScheduleProvider>(
        builder: (context, scheduleProvider, child) {
          // Placeholder for schedule list
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: 5, // Placeholder data
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: Text('Task/Schedule $index'),
                  subtitle: const Text('Placeholder schedule item'),
                  trailing: const Icon(Icons.schedule),
                  onTap: () {
                    // Navigate or action
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to task input
          Navigator.pushNamed(context, '/task-input');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
