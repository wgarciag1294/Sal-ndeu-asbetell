import 'package:flutter/material.dart';

void main() {
  runApp(const SalonBettellApp());
}

class SalonBettellApp extends StatelessWidget {
  const SalonBettellApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Salón Bettell',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent),
        useMaterial3: true,
      ),
      home: const MainMenuScreen(),
    );
  }
}

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    Center(child: Text('Bienvenida a Salón Bettell', style: TextStyle(fontSize: 22))),
    Center(child: Text('Catálogo de Servicios y Uñas', style: TextStyle(fontSize: 22))),
    Center(child: Text('Reservar una Cita', style: TextStyle(fontSize: 22))),
    Center(child: Text('Mi Perfil', style: TextStyle(fontSize: 22))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salón de Uñas Bettell'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.spa), label: 'Servicios'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Citas'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
