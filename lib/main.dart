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
  String _servicioSeleccionado = 'Uñas Acrílicas';

  void _irACitas(String servicio) {
    setState(() {
      _servicioSeleccionado = servicio;
      _selectedIndex = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      InicioScreen(onReservarTap: () => setState(() => _selectedIndex = 2)),
      ServiciosScreen(onElegirServicio: _irACitas),
      CitasScreen(servicioInicial: _servicioSeleccionado),
      const PerfilScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Salón de Uñas Bettell', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: screens[_selectedIndex],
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

class InicioScreen extends StatelessWidget {
  final VoidCallback onReservarTap;
  const InicioScreen({super.key, required this.onReservarTap});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.pink.shade50,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              const Icon(Icons.spa, size: 60, color: Colors.pinkAccent),
              const SizedBox(height: 12),
              const Text(
                'Bienvenida a Salón Bettell',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Especialistas en uñas acrílicas, gel, manicura y pedicura.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onReservarTap,
                icon: const Icon(Icons.calendar_month),
                label: const Text('Agendar mi cita ahora'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Card(
          child: ListTile(
            leading: Icon(Icons.access_time, color: Colors.pinkAccent),
            title: Text('Horario de Atención'),
            subtitle: Text('Lunes a Sábado: 9:00 AM - 7:00 PM'),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.location_on, color: Colors.pinkAccent),
            title: Text('Ubicación'),
            subtitle: Text('Santo Domingo Oeste, RD'),
          ),
        ),
      ],
    );
  }
}

class ServiciosScreen extends StatelessWidget {
  final Function(String) onElegirServicio;
  const ServiciosScreen({super.key, required this.onElegirServicio});

  final List<Map<String, String>> servicios = const [
    {'nombre': 'Uñas Acrílicas', 'precio': 'RD\$ 1,200', 'duracion': '1 hr 30 min'},
    {'nombre': 'Manicura en Gel', 'precio': 'RD\$ 700', 'duracion': '45 min'},
    {'nombre': 'Pedicura Spa', 'precio': 'RD\$ 850', 'duracion': '1 hr'},
    {'nombre': 'Retoque de Acrílico', 'precio': 'RD\$ 800', 'duracion': '1 hr'},
    {'nombre': 'Diseño y Pedrería', 'precio': 'RD\$ 300+', 'duracion': '30 min'},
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
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.pinkAccent,
              child: Icon(Icons.brush, color: Colors.white),
            ),
            title: Text(item['nombre']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('Duración: ${item['duracion']}'),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(item['precio']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.pink)),
                const Text('Reservar >', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            onTap: () => onElegirServicio(item['nombre']!),
          ),
        );
      },
    );
  }
}

class CitasScreen extends StatefulWidget {
  final String servicioInicial;
  const CitasScreen({super.key, required this.servicioInicial});

  @override
  State<CitasScreen> createState() => _CitasScreenState();
}

class _CitasScreenState extends State<CitasScreen> {
  final TextEditingController _nombreController = TextEditingController();
  late String _servicio;
  String _hora = '10:00 AM';

  @override
  void initState() {
    super.initState();
    _servicio = widget.servicioInicial;
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Reserva tu Cita', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        TextField(
          controller: _nombreController,
          decoration: const InputDecoration(
            labelText: 'Tu Nombre Completo',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person),
          ),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: _servicio,
          decoration: const InputDecoration(labelText: 'Servicio', border: OutlineInputBorder()),
          items: ['Uñas Acrílicas', 'Manicura en Gel', 'Pedicura Spa', 'Retoque de Acrílico', 'Diseño y Pedrería']
              .map((s) => DropdownMenuItem(value: s, child: Text(s)))
              .toList(),
          onChanged: (val) => setState(() => _servicio = val!),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: _hora,
          decoration: const InputDecoration(labelText: 'Horario Preferido', border: OutlineInputBorder()),
          items: ['9:00 AM', '10:00 AM', '11:30 AM', '2:00 PM', '4:00 PM', '5:30 PM']
              .map((h) => DropdownMenuItem(value: h, child: Text(h)))
              .toList(),
          onChanged: (val) => setState(() => _hora = val!),
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: () {
            final nombre = _nombreController.text.isEmpty ? 'Clienta' : _nombreController.text;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('¡Gracias $nombre! Cita solicitada para $_servicio a las $_hora.')),
            );
          },
          icon: const Icon(Icons.check_circle),
          label: const Text('Confirmar Cita'),
        ),
      ],
    );
  }
}

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        CircleAvatar(
          radius: 45,
          backgroundColor: Colors.pinkAccent,
          child: Icon(Icons.storefront, size: 45, color: Colors.white),
        ),
        SizedBox(height: 12),
        Text('Salón de Uñas Bettell', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text('Tu belleza en las mejores manos', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
        SizedBox(height: 24),
        Card(
          child: ListTile(
            leading: Icon(Icons.phone, color: Colors.pinkAccent),
            title: Text('Teléfono / WhatsApp'),
            subtitle: Text('+1 (809) 000-0000'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.camera_alt, color: Colors.pinkAccent),
            title: Text('Instagram'),
            subtitle: Text('@salonbettellsdo'),
          ),
        ),
      ],
    );
  }
}
