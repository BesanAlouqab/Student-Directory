import 'package:flutter/material.dart';

void main() {
  runApp(const StudentDirectoryApp());
}

/// A simple model class for one student.
class Student {
  final String name;
  final String id;
  final String major;
  final double gpa;
  final IconData icon;

  const Student({
    required this.name,
    required this.id,
    required this.major,
    required this.gpa,
    required this.icon,
  });
}

/// Dummy data: the list of students shown in the app.
const List<Student> students = [
  Student(
    name: 'Ahmad Khalil',
    id: '202301',
    major: 'Software Engineering',
    gpa: 3.6,
    icon: Icons.code,
  ),
  Student(
    name: 'Lina Saleh',
    id: '202302',
    major: 'Computer Science',
    gpa: 3.9,
    icon: Icons.computer,
  ),
  Student(
    name: 'Omar Haddad',
    id: '202303',
    major: 'Cyber Security',
    gpa: 3.2,
    icon: Icons.security,
  ),
  Student(
    name: 'Sara Nasser',
    id: '202304',
    major: 'Data Science',
    gpa: 3.8,
    icon: Icons.bar_chart,
  ),
  Student(
    name: 'Yousef Ali',
    id: '202305',
    major: 'Artificial Intelligence',
    gpa: 3.4,
    icon: Icons.psychology,
  ),
  Student(
    name: 'Maryam Odeh',
    id: '202306',
    major: 'Software Engineering',
    gpa: 3.7,
    icon: Icons.code,
  ),
  Student(
    name: 'Khaled Mansour',
    id: '202307',
    major: 'Computer Networks',
    gpa: 3.1,
    icon: Icons.router,
  ),
  Student(
    name: 'Huda Fares',
    id: '202308',
    major: 'Information Systems',
    gpa: 3.5,
    icon: Icons.storage,
  ),
  Student(
    name: 'Rami Yassin',
    id: '202309',
    major: 'Computer Science',
    gpa: 2.9,
    icon: Icons.computer,
  ),
  Student(
    name: 'Noor Hamdan',
    id: '202310',
    major: 'Data Science',
    gpa: 3.95,
    icon: Icons.bar_chart,
  ),
];

class StudentDirectoryApp extends StatelessWidget {
  const StudentDirectoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Directory',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const StudentListPage(),
    );
  }
}

class StudentListPage extends StatelessWidget {
  const StudentListPage({super.key});

  // Shows the details of the tapped student in a dialog.
  void _showStudentDetails(BuildContext context, Student student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(student.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Student ID: ${student.id}'),
            Text('Major: ${student.major}'),
            Text('GPA: ${student.gpa}'),
          ],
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Directory'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: true,
      ),
      // ListView.builder builds only the items that are visible on screen.
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(child: Icon(student.icon)),
              title: Text(
                student.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${student.major}\nID: ${student.id}'),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              // Tap a student to see the full record.
              onTap: () => _showStudentDetails(context, student),
            ),
          );
        },
      ),
    );
  }
}