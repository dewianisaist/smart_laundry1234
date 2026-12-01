import 'package:flutter/material.dart';

import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notifikasi = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF5FE),

      // APP BAR
      appBar: AppBar(
        title: const Text(
          'Profil Staff',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0757D6),
        foregroundColor: Colors.white,
      ),

      // ISI HALAMAN
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // BAGIAN 1 - FOTO DAN IDENTITAS PROFIL
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3984EF), Color(0xFF0757D6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 42,
                      backgroundImage: AssetImage('lib/assets/staff.png'),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Siti Amelia',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCEAFF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Staff / Kasir',
                      style: TextStyle(
                        color: Color(0xFF0757D6),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.mail_outline, color: Colors.white, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'siti@smartlaundry.id',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // BAGIAN 2 - INFORMASI AKUN
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Akun',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  informasiAkun(
                    Icons.person_outline,
                    'Nama Lengkap',
                    'Siti Amelia',
                  ),

                  const Divider(),

                  informasiAkun(
                    Icons.phone_outlined,
                    'Nomor WhatsApp',
                    '0812 3456 7890',
                  ),

                  const Divider(),

                  informasiAkun(
                    Icons.store_outlined,
                    'Cabang',
                    'SmartLaundry Pusat',
                  ),

                  const SizedBox(height: 12),

                  // TOMBOL EDIT PROFIL
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        tampilPesan('Edit Profil dipilih');
                      },
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Edit Profil'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF0757D6),
                        side: const BorderSide(color: Color(0xFF0757D6)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // BAGIAN 3 - PENGATURAN AKUN
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  // UBAH KATA SANDI
                  ListTile(
                    leading: const Icon(Icons.lock_outline),
                    title: const Text('Ubah Kata Sandi'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      tampilPesan('Ubah Kata Sandi dipilih');
                    },
                  ),

                  const Divider(height: 1),

                  // NOTIFIKASI
                  SwitchListTile(
                    secondary: const Icon(Icons.notifications_outlined),
                    title: const Text('Notifikasi'),
                    value: notifikasi,
                    activeColor: const Color(0xFF0757D6),
                    onChanged: (value) {
                      setState(() {
                        notifikasi = value;
                      });
                    },
                  ),

                  const Divider(height: 1),

                  // BANTUAN
                  ListTile(
                    leading: const Icon(Icons.help_outline),
                    title: const Text('Bantuan'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      tampilPesan('Bantuan dipilih');
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // BAGIAN 4 - TOMBOL KELUAR
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text('Keluar dari Akun'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // BAGIAN 5 - BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF0757D6),
        unselectedItemColor: Colors.grey,
        currentIndex: 3,
        onTap: (index) {
          if (index == 0) {
            tampilPesan('Menu Beranda');
          } else if (index == 1) {
            tampilPesan('Menu Transaksi');
          } else if (index == 2) {
            tampilPesan('Menu Stok');
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Transaksi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Stok',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  // METHOD UNTUK MENAMPILKAN INFORMASI AKUN
  Widget informasiAkun(IconData icon, String label, String nilai) {
    return Row(
      children: [
        Icon(icon, size: 22, color: Colors.blueGrey),

        const SizedBox(width: 10),

        Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),

        Flexible(
          child: Text(
            nilai,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  // METHOD UNTUK MENAMPILKAN PESAN
  void tampilPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }
}
