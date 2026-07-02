import 'package:flutter/material.dart';

void main() {
runApp(const MyApp());
}

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
home: const DashboardScreen(),
);
}
}

class DashboardScreen extends StatelessWidget {
const DashboardScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("Student Mitra Dashboard"),
),
body: GridView.count(
crossAxisCount: 2,
padding: const EdgeInsets.all(16),
children: [
Card(
child: InkWell(
onTap: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) => const NotesScreen(),
),
);
},
child: const Center(
child: Text("📚 Notes"),
),
),
),
const Card(child: Center(child: Text("📝 PYQ Papers"))),
const Card(child: Center(child: Text("🎥 Video Lectures"))),
const Card(child: Center(child: Text("💼 Jobs"))),
const Card(child: Center(child: Text("📅 Attendance"))),
const Card(child: Center(child: Text("👤 Profile"))),
],
),
);
}
}

class NotesScreen extends StatelessWidget {
const NotesScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("Notes"),
),
body: ListView(
children: [
ListTile(
title: const Text("C Programming"),
trailing: const Icon(Icons.arrow_forward_ios),
onTap: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) => const CProgrammingScreen(),
),
);
},
),
const ListTile(title: Text("Data Structures")),
const ListTile(title: Text("DBMS")),
const ListTile(title: Text("Operating System")),
const ListTile(title: Text("Computer Network")),
],
),
);
}
}

class CProgrammingScreen extends StatelessWidget {
const CProgrammingScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("C Programming"),
),
body: ListView(
children: const [
ListTile(title: Text("Introduction to C")),
ListTile(title: Text("Variables & Data Types")),
ListTile(title: Text("Operators")),
ListTile(title: Text("Loops")),
ListTile(title: Text("Functions")),
ListTile(title: Text("Arrays")),
],
),
);
}
}
