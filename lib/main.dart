import 'package:flutter/material.dart';
import 'model_db.dart';
import 'list_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Act3_2 Adrian Sanchez',
      home: const MyHomePage(),
    );
  }
}

// Pantalla principal de la aplicación
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  // Declaramos una variable que guardara toda la informacion
  late Future<List<ClassVehicle>> vehiclesFuture;
  List<ClassTeam> teams = [];

  // Variable que indica del equipo seleccionado
  String selectedTeam = 'Todos los equipos';

  // El evento "initState" se ejecuta cuando se crea esta pantalla
  @override
  void initState() {
    super.initState();

    // Cargamos todos vehículos de la base de datos
    vehiclesFuture = ClassDatabase().loadVehicles();

    // Cargamos los equipos de la base de datos
    ClassDatabase().loadTeams().then((loadedTeams) {
      // Comprobamos que la pantalla siga existiendo
      if (!mounted) return;

      // setState informa a Flutter que se a cambiado el filtro
      setState(() {
        teams = loadedTeams;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final title = 'Salesians Sarrià 26/27';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(title),
        centerTitle: true,

        // Botón del filtro
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            tooltip: 'Filtrar por equipo',

            onPressed: () {
              showTeamFilter(context);
            },
          ),
        ],
      ),

      body:
      FutureBuilder<List<ClassVehicle>>(
        future: vehiclesFuture,

        builder: (context, snapshot) {
          final vehicles = snapshot.data ?? <ClassVehicle>[];

          if (vehicles.isEmpty) { //Si no ha cargado ningún vehículo
            return const Center(
              child: Text('No hay vehículos disponibles.'),
            );
          }

          // Lista de todos los vehículos filtrados
          List<ClassVehicle> filteredVehicles = [];

          // Filtro(Sistema de filtraje)
          if (selectedTeam == 'Todos los equipos') {
            filteredVehicles = vehicles;
          } else {
            for (var vehicle in vehicles) {
              if (vehicle.nameTeam == selectedTeam) {
                filteredVehicles.add(vehicle);
              }
            }
          }

          // Comprobamos si el filtro ha devuelto algún vehículo
          if (filteredVehicles.isEmpty) {
            return const Center(
              child: Text('No hay vehículos de este equipo.'),
            );
          }

          // Enviamos la lista filtrada
          return WidgetVehicleList(filteredVehicles);
        },
      ),
    );
  }

  // Funcion que muestra la ventana
  void showTeamFilter(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Filtrar por equipo'),

          content: SizedBox(
            width: double.maxFinite,

            child: ListView(
              // adapta la altura de la lista
              shrinkWrap: true,
              children: [
                // Opción: Todos los vehículos
                ListTile(
                  title: const Text('Todos los equipos'),
                  selected: selectedTeam == 'Todos los equipos',
                  onTap: () {
                    // Actualizamos el equipo seleccionado
                    // y setState actualiza la interfaz
                    setState(() {
                      selectedTeam = 'Todos los equipos';
                    });

                    // Cerramos el diálogo
                    Navigator.pop(dialogContext);
                  },
                ),

                // map() recorre la lista de equipos y crea una opcion can cada uno
                // "..." incorpora todos esos elementos
                ...teams.map((team) {
                  return ListTile(
                    // Mostramos el nombre del equipo
                    title: Text(team.name),

                    // Marcamos el equipo seleccionado
                    selected: selectedTeam == team.name,

                    // Al seleccionar un equipo.
                    onTap: () {

                      // Guardamos el nombre
                      setState(() {
                        selectedTeam = team.name;
                      });

                      // Cerramos el diálogo
                      Navigator.pop(dialogContext);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}