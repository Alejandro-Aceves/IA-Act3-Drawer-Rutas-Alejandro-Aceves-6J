import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ToursScreen(), debugShowCheckedModeBanner: false));

class ToursScreen extends StatelessWidget {
  const ToursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Nuestros Tours'),
        backgroundColor: Colors.greenAccent.shade700,
        foregroundColor: Colors.white,
      ),
      drawer: const LifeToursDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagen con bordes redondeados
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network('https://raw.githubusercontent.com/Alejandro-Aceves/Imagenes-Para-Flutter-Alejandro-Aceves-6J-11-FEB-2026/refs/heads/main/NuevaYork.jpg', width: 200, height: 200, fit: BoxFit.cover),
            ),
            const SizedBox(height: 15),
            const Text('Explora destinos increíbles', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

class LifeToursDrawer extends StatelessWidget {
  const LifeToursDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, left: 20, bottom: 20),
            color: Colors.greenAccent.shade700,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(radius: 35, backgroundImage: NetworkImage('https://raw.githubusercontent.com/Alejandro-Aceves/Imagenes-Para-Flutter-Alejandro-Aceves-6J-11-FEB-2026/refs/heads/main/usuario1.png')),
                const SizedBox(height: 15),
                const Text('LifeTours', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Av. Principal 123', style: TextStyle(color: Colors.white, fontSize: 14)),
                const Text('contacto@lifetours.com', style: TextStyle(color: Colors.white, fontSize: 14)),
                const Text('+1 234 567 890', style: TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
          ),
          ListTile(leading: const Icon(Icons.map), title: const Text('Tours'), onTap: () => Navigator.pushNamed(context, '/')),
          ListTile(leading: const Icon(Icons.star), title: const Text('Reseñas'), onTap: () => Navigator.pushNamed(context, '/reviews')),
          ListTile(leading: const Icon(Icons.shopping_cart), title: const Text('Carrito'), onTap: () => Navigator.pushNamed(context, '/cart')),
          ListTile(leading: const Icon(Icons.person), title: const Text('Cuenta'), onTap: () => Navigator.pushNamed(context, '/account')),
        ],
      ),
    );
  }
}