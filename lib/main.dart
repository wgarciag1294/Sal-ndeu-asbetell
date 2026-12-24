import 'package:flutter/material.dart';
void main(){runApp(const SalonBettellApp());}
class SalonBettellApp extends StatelessWidget{
const SalonBettellApp({super.key});
@override
Widget build(BuildContext context){
return MaterialApp(debugShowCheckedModeBanner:false,title:'Salón Bettell',theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.pink),useMaterial3:true),home:const MainMenuScreen());
}
}
class MainMenuScreen extends StatefulWidget{
const MainMenuScreen({super.key});
@override
State<MainMenuScreen> createState()=>_MainMenuScreenState();
}
class _MainMenuScreenState extends State<MainMenuScreen>{
int _index=0;
String _servicio='Uñas Acrílicas';
final _nombre=TextEditingController();
final _telefono=TextEditingController();
DateTime _fecha=DateTime.now();
TimeOfDay _hora=const TimeOfDay(hour:10,minute:0);
List<String> _citas=[];
final List<Map<String,dynamic>> servicios=[
{'nombre':'Uñas Acrílicas','precio':'RD\$ 1,200','desc':'Uñas largas, fuertes y con diseño'},
{'nombre':'Manicura en Gel','precio':'RD\$ 700','desc':'Brillo que dura hasta 3 semanas'},
{'nombre':'Pedicura Spa','precio':'RD\$ 850','desc':'Relajación + uñas perfectas'},
{'nombre':'Uñas Soft Gel','precio':'RD\$ 1,000','desc':'Naturales y elegantes'},
];
void _agendar(){
if(_nombre.text.isEmpty){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Escribe tu nombre primero')));return;}
setState((){_citas.add('${_nombre.text} - $_servicio - ${_fecha.day}/${_fecha.month} - ${_hora.format(context)}');_nombre.clear();});
ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('¡Cita guardada! Te esperamos 💅')));
setState(()=>_index=2);
}
@override
Widget build(BuildContext context){
return Scaffold(
appBar:AppBar(title:const Text('Salón Bettell 💅'),backgroundColor:Colors.pink,foregroundColor:Colors.white,centerTitle:true),
body:_index==0?_inicio():_index==1?_servicios():_index==2?_citasPantalla():_perfil(),
bottomNavigationBar:BottomNavigationBar(currentIndex:_index,selectedItemColor:Colors.pink,onTap:(i)=>setState(()=>_index=i),items:const[
BottomNavigationBarItem(icon:Icon(Icons.home),label:'Inicio'),
BottomNavigationBarItem(icon:Icon(Icons.spa),label:'Servicios'),
BottomNavigationBarItem(icon:Icon(Icons.calendar_today),label:'Citas'),
BottomNavigationBarItem(icon:Icon(Icons.person),label:'Perfil'),
]),
);
}
Widget _inicio(){
return SingleChildScrollView(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(color:Colors.pink.shade50,borderRadius:BorderRadius.circular(20)),child:const Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Bienvenida a'),Text('Salón Bettell',style:TextStyle(fontSize:32,fontWeight:FontWeight.bold,color:Colors.pink)),SizedBox(height:8),Text('Uñas hermosas, hechas con amor en Hato Nuevo, Santo Domingo.')])),
const SizedBox(height:20),const Text('Servicios Populares',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:10),
...servicios.take(3).map((s)=>Card(child:ListTile(title:Text(s['nombre']),subtitle:Text(s['desc']),trailing:Text(s['precio'],style:const TextStyle(fontWeight:FontWeight.bold,color:Colors.pink))))),
const SizedBox(height:20),SizedBox(width:double.infinity,child:ElevatedButton(onPressed:()=>setState(()=>_index=2),style:ElevatedButton.styleFrom(backgroundColor:Colors.pink,foregroundColor:Colors.white,padding:const EdgeInsets.all(16)),child:const Text('Agendar mi cita ahora'))),
]));
}
Widget _servicios(){
return ListView.builder(padding:const EdgeInsets.all(16),itemCount:servicios.length,itemBuilder:(context,i){final s=servicios[i];return Card(child:ListTile(title:Text(s['nombre']),subtitle:Text(s['desc']),trailing:Text(s['precio'],style:const TextStyle(fontWeight:FontWeight.bold)),onTap:(){setState((){_servicio=s['nombre'];_index=2;});}));});
}
Widget _citasPantalla(){
return SingleChildScrollView(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
const Text('Agendar Cita',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),const SizedBox(height:16),
TextField(controller:_nombre,decoration:const InputDecoration(labelText:'Tu nombre',border:OutlineInputBorder())),const SizedBox(height:12),
TextField(controller:_telefono,decoration:const InputDecoration(labelText:'Tu teléfono',border:OutlineInputBorder()),keyboardType:TextInputType.phone),const SizedBox(height:12),
DropdownButtonFormField<String>(value:_servicio,decoration:const InputDecoration(labelText:'Servicio',border:OutlineInputBorder()),items:servicios.map((s)=>DropdownMenuItem(value:s['nombre'] as String,child:Text(s['nombre']))).toList(),onChanged:(v)=>setState(()=>_servicio=v!)),const SizedBox(height:12),
Row(children:[Expanded(child:OutlinedButton(onPressed:()async{final f=await showDatePicker(context:context,initialDate:_fecha,firstDate:DateTime.now(),lastDate:DateTime.now().add(const Duration(days:60)));if(f!=null)setState(()=>_fecha=f);},child:Text('Fecha: ${_fecha.day}/${_fecha.month}'))),const SizedBox(width:10),Expanded(child:OutlinedButton(onPressed:()async{final h=await showTimePicker(context:context,initialTime:_hora);if(h!=null)setState(()=>_hora=h);},child:Text('Hora: ${_hora.format(context)}')))]),const SizedBox(height:16),
SizedBox(width:double.infinity,child:ElevatedButton(onPressed:_agendar,style:ElevatedButton.styleFrom(backgroundColor:Colors.pink,foregroundColor:Colors.white,padding:const EdgeInsets.all(16)),child:const Text('Confirmar Cita'))),const SizedBox(height:20),
const Text('Mis Citas',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),const SizedBox(height:8),
if(_citas.isEmpty)const Text('Todavía no tienes citas. ¡Agenda la primera!'),
..._citas.map((c)=>Card(child:ListTile(leading:const Icon(Icons.check_circle,color:Colors.green),title:Text(c)))),
]));
}
Widget _perfil(){
return ListView(padding:const EdgeInsets.all(20),children:const[
Center(child:CircleAvatar(radius:50,backgroundColor:Colors.pink,child:Icon(Icons.person,size:50,color:Colors.white))),
SizedBox(height:12),Center(child:Text('Mi Perfil',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold))),SizedBox(height:20),
ListTile(leading:Icon(Icons.store),title:Text('Salón Bettell'),subtitle:Text('Hato Nuevo, Santo Domingo')),
ListTile(leading:Icon(Icons.phone),title:Text('Teléfono'),subtitle:Text('(809) 000-0000')),
ListTile(leading:Icon(Icons.access_time),title:Text('Horario'),subtitle:Text('Lun a Sáb - 9:00 AM a 7:00 PM')),
ListTile(leading:Icon(Icons.star),title:Text('Puntos'),subtitle:Text('Tienes 0 puntos - Agenda y gana')),
]);
}
}
