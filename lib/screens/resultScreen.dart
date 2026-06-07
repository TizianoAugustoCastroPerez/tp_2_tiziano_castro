import 'package:flutter/material.dart';
import '../../screens/dataScreen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resultados"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text("Producto más caro:",),
            Text("Nombre: ${DataScreen.productoMasCaro!.name}",),
            Text("Descripción: ${DataScreen.productoMasCaro!.description}"),

            const SizedBox(height: 25),

            const Text("Producto más barato:",),
            Text("Nombre: ${DataScreen.productoMasBarato!.name}",),
            Text("Descripción: ${DataScreen.productoMasBarato!.description}",),

            const SizedBox(height: 25),

            const Text("Producto con mayor cantidad:",),
            Text("Nombre: ${DataScreen.mayorCantidad!.name}",),
            Text("Descripción: ${DataScreen.mayorCantidad!.description}",),

            const SizedBox(height: 25),

            const Text("Producto con menor cantidad:",),
            Text("Nombre: ${DataScreen.menorCantidad!.name}",),
            Text("Descripción: ${DataScreen.menorCantidad!.description}",),

            const SizedBox(height: 25),

            const Text("Promedio de precios:",),
            Text("\$${DataScreen.promedio.toStringAsFixed(2)}",),
          ],
        ),
      ),
    );
  }
}