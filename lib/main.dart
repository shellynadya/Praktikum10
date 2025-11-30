import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh Navigasi & TabBar',
      debugShowCheckedModeBanner: false,
      // halaman awal
      initialRoute: '/',
      // daftar named routes
      routes: {
        '/': (context) => const MainTabPage(),
        '/home': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}

/// Halaman utama yang berisi TabBar (Home, Profile, Settings)
class MainTabPage extends StatelessWidget {
  const MainTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // jumlah tab
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Contoh Navigasi'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.person), text: 'Profile'),
              Tab(icon: Icon(Icons.settings), text: 'Settings'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            HomePage(),
            ProfilePage(),
            SettingsPage(),
          ],
        ),
      ),
    );
  }
}

/// =======================
///       HOME PAGE
/// =======================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ini adalah Halaman Utama (HomePage)',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // pindah ke halaman profil dengan named route
                Navigator.pushNamed(context, '/profile');
              },
              child: const Text('Pergi ke Halaman Profil'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                // pindah ke halaman pengaturan dengan named route
                Navigator.pushNamed(context, '/settings');
              },
              child: const Text('Pergi ke Halaman Pengaturan'),
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================
///      PROFILE PAGE
/// =======================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Profil'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ini adalah Halaman Profil (ProfilePage)',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // kembali ke halaman sebelumnya (Home)
                Navigator.pop(context);
              },
              child: const Text('Back ke Home'),
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================
///     SETTINGS PAGE
/// =======================
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Pengaturan'),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ini adalah Halaman Pengaturan (SettingsPage)',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // kembali ke halaman sebelumnya (Home)
                Navigator.pop(context);
              },
              child: const Text('Back ke Home'),
            ),
          ],
        ),
      ),
    );
  }
}
