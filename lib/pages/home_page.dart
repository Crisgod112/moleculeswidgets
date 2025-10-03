import 'package:flutter/material.dart';
import '../widgets/custom_input.dart';
import '../widgets/user_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Molecular Widgets Demo"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            
            CustomInput(
              hintText: "Buscar...",
              icon: Icons.search,
              buttonText: "Ir",
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Búsqueda realizada")),
                );
              },
            ),
            const SizedBox(height: 20),

            UserCard(
              name: "Olise",
              imageUrl: null, 
              buttonText: "Seguir",
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Siguiendo a Olise")),
                );
              },
            ),
            const SizedBox(height: 20),

            UserCard(
              name: "Iñigo",
              imageUrl: null, 
              buttonText: "Eliminar",
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Eliminado Iñigo")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
