import 'package:flutter/material.dart';
import '../notification_service.dart';

class ReminderPage extends StatelessWidget {
  const ReminderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reminder App")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await NotificationService().scheduleAfterSeconds(15);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Reminder set for 5 seconds ⏰")),
            );
          },
          child: const Text("Set 5-Second Reminder"),
        ),
      ),
    );
  }
}
