import 'package:flutter/material.dart';

class Profil extends StatelessWidget {
const Profil({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
home: Scaffold(
appBar: AppBar(
title: const Text("Profil Pertamaku"),
backgroundColor: Colors.blueAccent,
),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
// Widget Ikon (Bisa dianggap sebagai foto profil)
const Icon(Icons.account_circle, size: 100, color:
Colors.blue),

// Widget Teks Nama
const Text(
"annisaa",
style: TextStyle(fontSize: 24, fontWeight:
FontWeight.bold),
),

// Widget Teks Deskripsi
const Text("Siswa SMK Multimedia - Belajar Flutter"),

const SizedBox(height: 20), // Memberi jarak kosong

// Widget Row untuk info tambahan
Row(

mainAxisAlignment: MainAxisAlignment.center,
children: const [
Icon(Icons.location_on, color: Colors.red),
Text("Jakarta, Indonesia"),
],
),
],
),
),
),
);
}
}