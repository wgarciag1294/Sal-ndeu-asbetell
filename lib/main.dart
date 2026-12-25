import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const SalonBettellApp());

class SalonBettellApp extends StatelessWidget {
  const SalonBettellApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Salón Bettell',
      theme: ThemeData(colorSchemeSeed: Colors.pink, useMaterial3: true),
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
  int _index = 0;
  String _servicio = 'Uñas Acrílicas';
  final _nombre = TextEditingController();
  final _telefono = TextEditingController();
  DateTime _fecha = DateTime.now();
  TimeOfDay _hora = const TimeOfDay(hour: 10, minute: 0);
  final List<String> _citas = [];

  final List<Map<String, dynamic>> servicios = [
    {'nombre': 'Uñas Acrílicas', 'precio': 'RD\$ 1,200', 'desc': 'Uñas largas, fuertes y con diseño'},
    {'nombre': 'Manicura en Gel', 'precio': 'RD\$ 700', 'desc': 'Brillo que dura hasta 3 semanas'},
    {'nombre': 'Pedicura Spa', 'precio': 'RD\$ 850', 'desc': 'Relajación + uñas perfectas'},
  ];

  // Aquí pones los nombres de las fotos que subas a assets/images/
  final List<String> fotos = ['assets/images/unas1.jpg', 'assets/images/unas2.jpg'];

  Future<void> _agendar() async {
    if (_nombre.text.isEmpty || _telefono.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor escribe tu nombre y teléfono')),
      );
      return;
    }

    const String telefonoSalon = '18495021207'; // <-- PON TU NÚMERO AQUÍ (1 + 809/829/849 + número)
    final String fechaTxt = '${_fecha.day}/${_fecha.month}/${_fecha.year}';
    final String horaTxt = _hora.format(context);

    setState(() {
      _citas.add('$_servicio - ${_nombre.text} ($fechaTxt a las $horaTxt)');
    });

    final String mensaje =
        'Hola Salón Bettell, quiero confirmar mi cita:\n'
        '• *Clienta:* ${_nombre.text}\n'
        '• *Teléfono:* ${_telefono.text}\n'
        '• *Servicio:* $_servicio\n'
        '• *Fecha:* $fechaTxt\n'
        '• *Hora:* $horaTxt';
final Uri url = Uri.https('wa.me', '/18495021207', {'text': mensaje});

    
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  Widget _inicio() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Servicios Populares', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...servicios.map((s) => Card(
              child: ListTile(
                title: Text(s['nombre'], style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(s['desc']),
                trailing: Text(s['precio'], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.pink)),
                onTap: () => setState(() {
                  _servicio = s['nombre'];
                  _index = 2;
                }),
              ),
            )),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, foregroundColor: Colors.white),
            onPressed: () => setState(() => _index = 2),
            child: const Text('Agendar mi cita ahora'),
          ),
        ),
      ],
    );
  }

  Widget _galeria() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: fotos.length,
      itemBuilder: (context, i) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          fotos[i],
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: Colors.pink[50],
            alignment: Alignment.center,
            padding: const EdgeInsets.all(8),
            child: Text('Sube aquí:\n${fotos[i]}', textAlign: TextAlign.center, style: const TextStyle(color: Colors.pink)),
          ),
        ),
      ),
    );
  }

  Widget _citasPantalla() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Agendar Cita', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          TextField(controller: _nombre, decoration: const InputDecoration(labelText: 'Tu nombre', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _telefono, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Tu teléfono', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _servicio,
            decoration: const InputDecoration(labelText: 'Servicio', border: OutlineInputBorder()),
            items: servicios.map((s) => DropdownMenuItem<String>(value: s['nombre'], child: Text(s['nombre']))).toList(),
            onChanged: (v) => setState(() => _servicio = v!),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    final f = await showDatePicker(
                      context: context,
                      initialDate: _fecha,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 60)),
                    );
                    if (f != null) setState(() => _fecha = f);
                  },
                  child: Text('Fecha: ${_fecha.day}/${_fecha.month}/${_fecha.year}'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    final h = await showTimePicker(context: context, initialTime: _hora);
                    if (h != null) setState(() => _hora = h);
                  },
                  child: Text('Hora: ${_hora.format(context)}'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _agendar,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
              icon: const Icon(Icons.send),
              label: const Text('Confirmar por WhatsApp'),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Mis Citas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (_citas.isEmpty) const Text('Todavía no tienes citas. ¡Agenda la primera!'),
          ..._citas.map((c) => Card(child: ListTile(leading: const Icon(Icons.check_circle, color: Colors.green), title: Text(c)))),
        ],
      ),
    );
  }

  Widget _perfil() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Center(child: CircleAvatar(radius: 50, backgroundColor: Colors.pink, child: Icon(Icons.person, size: 50, color: Colors.white))),
        SizedBox(height: 12),
        Center(child: Text('Mi Perfil', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
        SizedBox(height: 16),
        ListTile(leading: Icon(Icons.store), title: Text('Salón Bettell'), subtitle: Text('calle 20 #71 respaldo rosa, Santo Domingo Oeste')),
        ListTile(leading: Icon(Icons.access_time), title: Text('Horario'), subtitle: Text('Lunes a Sábado: 8:00 AM - 7:00 PM')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pantallas = [_inicio(), _galeria(), _citasPantalla(), _perfil()];
    return Scaffold(
      appBar: AppBar(title: const Text('Salón Bettell', style: TextStyle(fontWeight: FontWeight.bold))),
      body: pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey[700],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.photo_library), label: 'Galería'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Citas'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
class HorarioSalon {
  static const Map<int, Map<String, int>?> horarios = {
    DateTime.monday: {'apertura': 8, 'cierre': 19},    // Lunes: 8:00 AM - 7:00 PM
    DateTime.tuesday: {'apertura': 8, 'cierre': 18},   // Martes: 8:00 AM - 6:00 PM
    DateTime.wednesday: {'apertura': 8, 'cierre': 14}, // Miércoles: 8:00 AM - 2:00 PM
    DateTime.thursday: {'apertura': 8, 'cierre': 19},  // Jueves: 8:00 AM - 7:00 PM
    DateTime.friday: {'apertura': 8, 'cierre': 19},    // Viernes: 8:00 AM - 7:00 PM
    DateTime.saturday: {'apertura': 8, 'cierre': 19},  // Sábado: 8:00 AM - 7:00 PM
    DateTime.sunday: null,                             // Domingo: Cerrado
  };

  /// Verifica si una fecha y hora específica cae dentro del horario laboral
  static bool estaAbierto(DateTime fechaHora) {
    final horarioDia = horarios[fechaHora.weekday];
    if (horarioDia == null) return false; // Domingo cerrado

    final hora = fechaHora.hour;
    final minuto = fechaHora.minute;

    final apertura = horarioDia['apertura']!;
    final cierre = horarioDia['cierre']!;

    if (hora < apertura) return false;
    if (hora > cierre || (hora == cierre && minuto > 0)) return false;

    return true;
  }

  /// Devuelve la lista de horas disponibles (en intervalos de 1 hora) para una fecha
  static List<String> obtenerHorasDisponibles(DateTime fecha) {
    final horarioDia = horarios[fecha.weekday];
    if (horarioDia == null) return [];

    List<String> horas = [];
    for (int h = horarioDia['apertura']!; h < horarioDia['cierre']!; h++) {
      final formato12h = h > 12 ? '${h - 12}:00 PM' : (h == 12 ? '12:00 PM' : '$h:00 AM');
      horas.add(formato12h);
    }
    return horas;
  }
}