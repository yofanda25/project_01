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
      title: 'Profil Page',
      theme: ThemeData(
        primaryColor: const Color(0xFF0D47A1),
      ),
      home: const ProfilPage(),
    );
  }
}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    String nama = "Yofanda Egi Anandya";
    String nim = "240103121";
    String prodi = "S1 Teknik Informatika";
    String alamat = "Wonosari Klaten";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Profil"),
        backgroundColor: const Color(0xFF0D47A1),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),

          // Foto Profil
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundColor: const Color(0xFF0D47A1),
              child: const CircleAvatar(
                radius: 55,
                backgroundImage: AssetImage('assets/profile.jpg'),
              ),
            ),
          ),

          const SizedBox(height: 15),

          // Nama
          Text(
            nama,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 20),

          // List Data (FULL KE BAWAH)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                buildCard("NIM", nim),
                buildCard("Program Studi", prodi),
                buildCard("Alamat", alamat),
                buildCard("Status", "Mahasiswa"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF0D47A1), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 4,
            offset: const Offset(1, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Judul kiri
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF0D47A1),
              fontWeight: FontWeight.bold,
            ),
          ),

          // Value kanan
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}