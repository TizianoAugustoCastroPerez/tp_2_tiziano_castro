import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../entities/product.dart';

class DataScreen extends StatelessWidget {
  DataScreen({super.key});

  static Product? productoMasCaro;
  static Product? productoMasBarato;
  static Product? mayorCantidad;
  static Product? menorCantidad;
  static double sumaPrecios = 0;
  static int cantidadProductos = 0;
  static double promedio = 0;

  @override
  Widget build(BuildContext context) {
    final TextEditingController enterN = TextEditingController();
    final TextEditingController enterP = TextEditingController();
    final TextEditingController enterQ = TextEditingController();
    final TextEditingController enterD = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ingreso de productos"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Text("Nombre"),
            const SizedBox(height: 10),

            SizedBox(
              width: 300,
              child: TextField(
                controller: enterN,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text("Descripción"),
            const SizedBox(height: 10),

            SizedBox(
              width: 300,
              child: TextField(
                controller: enterD,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text("Precio"),
            const SizedBox(height: 10),

            SizedBox(
              width: 300,
              child: TextField(
                controller: enterP,
                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text("Cantidad"),
            const SizedBox(height: 10),

            SizedBox(
              width: 300,
              child: TextField(
                controller: enterQ,
                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                ElevatedButton(
                  onPressed: () {
                    if (enterN.text.isNotEmpty &&
                        enterD.text.isNotEmpty &&
                        double.tryParse(enterP.text) != null &&
                        double.tryParse(enterQ.text) != null) {
                      Product newProduct = Product(
                        name: enterN.text,
                        description: enterD.text,
                        price: double.parse(enterP.text),
                        quantity: double.parse(enterQ.text),
                      );

                      if (cantidadProductos == 0) {
                        productoMasCaro = newProduct;
                        productoMasBarato = newProduct;
                        mayorCantidad = newProduct;
                        menorCantidad = newProduct;
                      }
                      if (newProduct.price > productoMasCaro!.price) {
                        productoMasCaro = newProduct;
                      }
                      if (newProduct.price < productoMasBarato!.price) {
                        productoMasBarato = newProduct;
                      }
                      if (newProduct.quantity > mayorCantidad!.quantity) {
                        mayorCantidad = newProduct;
                      }
                      if (newProduct.quantity < menorCantidad!.quantity) {
                        menorCantidad = newProduct;
                      }

                      sumaPrecios += newProduct.price;
                      cantidadProductos++;
                      promedio = sumaPrecios/cantidadProductos;

                      enterN.clear();
                      enterD.clear();
                      enterP.clear();
                      enterQ.clear();

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Producto guardado con éxito",
                          ),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Complete correctamente todos los campos",
                          ),
                        ),
                      );
                    }
                  },

                  child: const Text(
                    "Guardar",
                  ),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    if (cantidadProductos > 0) {
                      context.go('/result');
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Debe ingresar al menos un producto",
                          ),
                        ),
                      );
                    }
                  },

                  child: const Text(
                    "Calcular",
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