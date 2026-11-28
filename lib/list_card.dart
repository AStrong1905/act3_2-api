import 'package:flutter/material.dart';
import 'model_db.dart';
import 'card.dart';

// Widget personalizado que muestra todos los registros
class WidgetVehicleList extends StatelessWidget {
  final List<ClassVehicle> vehicles;

  // Constructor: recibe y guarda la lista de vehículos
  const WidgetVehicleList(this.vehicles, {super.key});

  @override
  Widget build(BuildContext context) {
    return _buildList(context);
  }

  Widget _buildList(BuildContext context) {
    return ListView.builder(
      itemCount: vehicles.length,
      padding: const EdgeInsets.all(12),

      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Center(
            child: WidgetVehicleCard(vehicles[index]),
          ),
        );
      },
    );
  }
}
