import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  // Controllers
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController hoursController = TextEditingController();

  // Data list
  List<String> sessions = [];

  // Add session function
  void _addSession() {
    if (subjectController.text.isEmpty || hoursController.text.isEmpty) {
      return;
    }

    setState(() {
      sessions.add(
        '${subjectController.text} - ${hoursController.text} hours',
      );
      subjectController.clear();
      hoursController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Tracker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Subject TextField
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(
                labelText: 'Subject Studied',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            // Hours TextField
            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Hours Studied',
                border: OutlineInputBorder(),
                
              ),
            ),

            const SizedBox(height: 16),

            // Button
            ElevatedButton(
              onPressed: _addSession,
              child: const Text('Add Study Session'),
            ),

            const SizedBox(height: 16),

            // List of sessions
            Expanded(
              child: ListView.builder(
                itemCount: sessions.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.book),
                      title: Text(sessions[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
