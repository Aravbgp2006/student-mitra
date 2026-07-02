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



