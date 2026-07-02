import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
home: const AuthScreen(),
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
  actions: [
    IconButton(
      icon: const Icon(Icons.logout),
      onPressed: () async {
        await FirebaseAuth.instance.signOut();

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const AuthScreen(),
          ),
        );
      },
    ),
  ],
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
ListTile(
  title: const Text("Introduction to C"),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PdfScreen(),
      ),
    );
  },
),),
ListTile(title: Text("Variables & Data Types")),
ListTile(title: Text("Operators")),
ListTile(title: Text("Loops")),
ListTile(title: Text("Functions")),
ListTile(title: Text("Arrays")),
),
);
}
}
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLogin = true;

  Future<void> submit() async {
    try {
      if (isLogin) {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
      } else {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const DashboardScreen(),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Mitra Login"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: submit,
              child: Text(
                isLogin ? "Login" : "Create Account",
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  isLogin = !isLogin;
                });
              },
              child: Text(
                isLogin
                    ? "Create new account"
                    : "Already have an account?",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class PdfScreen extends StatelessWidget {
  const PdfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("C Programming PDF"),
      ),
      body: const SfPdfViewer.asset(
        'assets/pdfs/c_programming.pdf',
      ),
    );
  }
}