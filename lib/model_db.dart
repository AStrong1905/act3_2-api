import 'package:flutter/services.dart';
import 'dart:convert';

class ClassVehicle {
  final String name;
  final String nameTeam;
  final String? img;

  ClassVehicle({required this.name, required this.nameTeam, required this.img});
}

class ClassTeam {
  final String id;
  final String name;

  ClassTeam({required this.id, required this.name});
}

class ClassDatabase {
  Future<List<ClassVehicle>> loadVehicles() async {
    List<ClassVehicle> vehicles = [];
    try {
      // Cargar el archivo JSON
      String response = await rootBundle.loadString('assets/data/db.json');
      Map<String, dynamic> datos = json.decode(response);

      List dbTeams = datos['teams'];
      List dbVehicles = datos['vehicles'];

      // Recorrer todos los vehículos
      for (var vehicle in dbVehicles) {
        String nombreEquipo = 'Sin equipo';

        // Buscar el equipo
        for (var team in dbTeams) {
          if (team['id'] == vehicle['teamId']) {
            nombreEquipo = team['name'];
            break;
          }
        }

        // Crear el vehículo y añadirlo a la lista
        vehicles.add(
          ClassVehicle(
            name: vehicle['name'],
            nameTeam: nombreEquipo,
            img: vehicle['imagen'],
          ),
        );
      }
    } catch (exception) {
      print('ERROR: $exception');
    }
    return vehicles;
  }

  Future<List<ClassTeam>> loadTeams() async {
    List<ClassTeam> teams = [];

    try {
      // Cargamos el archivo JSON
      String response = await rootBundle.loadString('assets/data/db.json');
      Map<String, dynamic> datos = json.decode(response);

      List dbTeams = datos['teams'];

      // Recorremos todos los equipos del JSON
      for (var team in dbTeams) {
        teams.add(ClassTeam(id: team['id'].toString(), name: team['name']));
      }
    } catch (exception) {
      print('ERROR al cargar equipos: $exception');
    }
    return teams;
  }
}
