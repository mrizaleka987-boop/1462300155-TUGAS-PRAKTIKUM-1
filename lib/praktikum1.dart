import 'package:flutter/material.dart';

class Praktikum1Page extends StatefulWidget {
  const Praktikum1Page({super.key});

  @override
  State<Praktikum1Page> createState() => _Praktikum1PageState();
}

class _Praktikum1PageState extends State<Praktikum1Page> {
  bool tampilDetail = false;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: Text(tampilDetail ? "Detail Buku" : "Project 1"),
        centerTitle: true,
      ),

      body: selectedIndex == 0
          ? (tampilDetail ? detailBuku() : menuKategori())
          : selectedIndex == 1
          ? halamanKoleksi()
          : halamanProfil(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.indigo,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Koleksi",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }

  // ================= MENU AWAL =================

  Widget menuKategori() {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/buku.jpg',
                    width: 350,
                    height: 130,
                    fit: BoxFit.cover,
                  ),
                ),
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Ruang Baca Digital",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                      ),
                    ),
                    Text(
                      "Pinjam & Baca Buku Secara Gratis",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: 260,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    tampilDetail = true;
                  });
                },
                child: const Text(
                  "Fiksi & Novel",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: 260,
              height: 45,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text(
                  "Teknologi & IT",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: 260,
              height: 45,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text(
                  "Sains & Matematika",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: 260,
              height: 45,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text(
                  "Sejarah Dunia",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= DETAIL BUKU =================

  Widget detailBuku() {
    return SingleChildScrollView(
      child: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/bukuhujan.jpg',
                  height: 220,
                  width: 250,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 15),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Hujan",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Tere Liye",
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Novel fiksi ilmiah bertema persahabatan, cinta, dan melupakan, berlatar masa depan setelah bencana besar.",
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.lightBlue.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "320 Hal",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "Bahasa Indo",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("Konfirmasi Pinjam"),
                          content: const Text(
                            "Apakah Anda yakin ingin meminjam buku Hujan selama 7 hari?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text("Batal"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Buku berhasil dipinjam"),
                                  ),
                                );
                              },
                              child: const Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Text(
                    "Pinjam Buku",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              OutlinedButton(
                onPressed: () {
                  setState(() {
                    tampilDetail = false;
                  });
                },
                child: const Text("Kembali"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HALAMAN KOLEKSI =================

  Widget halamanKoleksi() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.menu_book, size: 80, color: Colors.indigo),
          SizedBox(height: 15),
          Text(
            "Daftar Koleksi Buku",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // ================= HALAMAN PROFIL =================

  Widget halamanProfil() {
    return const SizedBox();
  }
}
