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
import 'package:flutter/material.dart';

void main() {
  runApp(const SalonBettellApp());
}

class SalonBettellApp extends StatelessWidget {
  const SalonBettellApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Salón de Uñas Bettell',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink.shade200),
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int _indiceActual = 1; // Inicia en la pestaña de Servicios para que la veas de una vez

  void _irACitas() {
    setState(() {
      _indiceActual = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pantallas = [
      const Center(child: Text('Bienvenida a Salón Bettell', style: TextStyle(fontSize: 20))),
      PantallaServicios(onReservar: _irACitas),
      const Center(child: Text('Aquí irá el formulario de Citas', style: TextStyle(fontSize: 18))),
      const Center(child: Text('Información y contacto del Salón', style: TextStyle(fontSize: 18))),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Salón de Uñas Bettell'),
        centerTitle: true,
        backgroundColor: Colors.pink.shade100,
      ),
      body: pantallas[_indiceActual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceActual,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.pink.shade700,
        onTap: (index) {
          setState(() {
            _indiceActual = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.spa), label: 'Servicios'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Citas'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}

class PantallaServicios extends StatelessWidget {
  final VoidCallback onReservar;

  const PantallaServicios({super.key, required this.onReservar});

  final List<Map<String, String>> servicios = const [
    {
      'nombre': 'Manicura Clásica',
      'precio': 'RD\$ 500',
      'duracion': '45 min',
      'descripcion': 'Limpieza, limado, cutículas y esmaltado tradicional.',
    },
    {
      'nombre': 'Esmaltado en Gel',
      'precio': 'RD\$ 800',
      'duracion': '1 hora',
      'descripcion': 'Brillo duradero de hasta 3 semanas con secado en lámpara.',
    },
    {
      'nombre': 'Uñas Acrílicas / Esculpidas',
      'precio': 'RD\$ 1,500',
      'duracion': '1 hora 30 min',
      'descripcion': 'Extensión y diseño personalizado con acabado resistente.',
    },
    {
      'nombre': 'Pedicura Spa',
      'precio': 'RD\$ 900',
      'duracion': '1 hora',
      'descripcion': 'Exfoliación, hidratación profunda, masaje y esmaltado.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: servicios.length,
      itemBuilder: (context, index) {
        final item = servicios[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item['nombre']!,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      item['precio']!,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink.shade700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(item['descripcion']!, style: TextStyle(color: Colors.grey.shade700)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(item['duracion']!, style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: onReservar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink.shade100,
                        foregroundColor: Colors.pink.shade900,
                      ),
                      child: const Text('Reservar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
