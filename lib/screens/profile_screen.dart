import 'package:fitness_app/screens/home_screen.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = "John Doe";
  int age = 28;
  double height = 180;
  double weight = 80;

  void _editProfile() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Edit Profile"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(onChanged: (val) => name = val, decoration: const InputDecoration(labelText: "Name")),
            TextField(onChanged: (val) => age = int.tryParse(val) ?? age, decoration: const InputDecoration(labelText: "Age")),
            TextField(onChanged: (val) => height = double.tryParse(val) ?? height, decoration: const InputDecoration(labelText: "Height (cm)")),
            TextField(onChanged: (val) => weight = double.tryParse(val) ?? weight, decoration: const InputDecoration(labelText: "Weight (kg)")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              setState(() {});
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: Colors.white,
     appBar: AppBar(
  backgroundColor: const Color.fromARGB(255, 21, 22, 23),
  elevation: 0,
  leading: IconButton(
    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
    onPressed: () {
      Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
    },
  ),
  title: const Text(
    "Profile",
    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
  centerTitle: true,
),      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(children: [
          const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
            const SizedBox(height: 10),
            Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
          Column(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Container(
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1), // Optional: add a border
        borderRadius: BorderRadius.circular(8.0), // Optional: rounded corners
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Name:"),
          Text("$name", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    ),
        SizedBox(height: 10),

    Container(
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1), // Optional: add a border
        borderRadius: BorderRadius.circular(8.0), // Optional: rounded corners
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Age:"),
          Text("$age", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    ),
    SizedBox(height: 10),
    Container(
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Height:"),
          Text("${height.toStringAsFixed(0)} cm", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    ),
        SizedBox(height: 10),

    Container(
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Weight:"),
          Text("${weight.toStringAsFixed(0)} kg", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    ),
  ],
),


const SizedBox(height: 20),
ElevatedButton(onPressed: _editProfile, child: const Text("Edit Profile")),

          ],)
        ),
      ),
    );
  }
}
