import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final List<String> daftarkegiatan = [
    "beli makan siang",
    "bayar listrik",
    "bayar uang kas sekolah",
    "beli pulsa",
    "bensin motor",
    "beli kuota internet",
    "menabung",
  ];

  final List<Color> warnaPastel = [
    Color(0xFFFFC1CC), // pink soft
    Color(0xFFB5EAD7), // mint
    Color(0xFFC7CEEA), // lavender
    Color(0xFFFFDAC1), // peach
    Color(0xFFE2F0CB), // hijau muda
    Color(0xFFFFD6E0), // rose
    Color(0xFFBDE0FE), // baby blue
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Keuangan"),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        itemCount: daftarkegiatan.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
                horizontal: 15, vertical: 5),

            child: Container(
             
              color: index % 2 == 0
                  ? Colors.blue[50]
                  : Colors.green[50],

              child: ListTile(
              
                leading: CircleAvatar(
                  backgroundColor:
                      warnaPastel[index % warnaPastel.length],
                  child: const Icon(
                    Icons.monetization_on,
                    color: Colors.white,
                  ),
                ),
                title: Text(daftarkegiatan[index]),
                subtitle: const Text("Hari ini"),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                ),
                onTap: () {
                  print(
                      "Anda mengklik ${daftarkegiatan[index]}");
                },
              ),
            ),
          );
        },
      ),
    );
  }
}