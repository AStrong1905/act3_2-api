import 'package:flutter/material.dart';

import 'model_db.dart';

// Creamos un Widget personalizado(StatelessWidget)
class WidgetVehicleCard extends StatelessWidget {
  final ClassVehicle vehicle; // Declaro la clase de Vehiculos

  const WidgetVehicleCard(this.vehicle, {super.key}); // Constructor de Widget

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350, // Ancho de la tarjeta
      height: 200, // Alto de la tarjeta
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

        // Evitamos que el contenido sobresalga
        clipBehavior: Clip.antiAlias,

        // Contenido de la tarjeta
        child: Column(
          children: <Widget>[
            // Imagen del vehiculo
            SizedBox(
              height: 130, // Altura reservada para la imagen
              child: Padding(
                padding: const EdgeInsets.all(12),

                // Comprobamos si el vehículo tiene una ruta de imagen válida
                child: vehicle.img != null && vehicle.img!.isNotEmpty
                    ? Image.asset(
                        vehicle.img!,

                        // Ajustamos la imagen para que se vea completa
                        fit: BoxFit.contain,

                        // Si surge un error con la img
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.directions_car, size: 30);
                        },
                      )
                    // Si no existe una img
                    : const Icon(Icons.directions_car, size: 30),
              ),
            ),

            // Texto del vehiculo
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  vehicle.name,

                  // Aspecto del texto
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // Espacio entre textos
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    vehicle.nameTeam,

                    // Aspecto del texto
                    style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 15
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
