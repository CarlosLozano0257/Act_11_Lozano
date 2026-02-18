import 'package:flutter/material.dart';

void main() {
  runApp(const GameshopApp());
}

class GameshopApp extends StatelessWidget {
  const GameshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gameshop',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto', // Puedes cambiarla por la fuente de tu proyecto
      ),
      home: const MyOrdersScreen(),
    );
  }
}

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  // Color principal de tu app
  final Color primaryBlue = const Color(0xFF1E88E5); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // --- HEADER (Parte de arriba con la G y línea) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'G',
                    style: TextStyle(
                      color: primaryBlue,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Icon(
                    Icons.account_circle_outlined,
                    color: Colors.black87,
                    size: 30,
                  ),
                ],
              ),
            ),
            // Línea de separación
            Divider(height: 1, thickness: 1, color: Colors.grey[300]),

            // --- CONTENIDO PRINCIPAL ---
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                children: [
                  const SizedBox(height: 10),
                  // Botón de regresar
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                      onPressed: () {
                        // Acción para volver
                      },
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                    ),
                  ),
                  const SizedBox(height: 5),

                  // Título
                  Text(
                    'My Orders',
                    style: TextStyle(
                      color: primaryBlue,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Sección "Realizar Pago"
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Realizar Pago',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Data: 33-07-3578',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      // Botón "completar"
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: primaryBlue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'completar',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // --- LISTA DE JUEGOS ---
                  // Item 1: Roblox
                  _buildOrderItem(
                    iconUrl: 'https://upload.wikimedia.org/wikipedia/commons/3/3a/Roblox_player_icon_black.svg', 
                    title: 'Roblox',
                    price: '\$99.99',
                    quantity: 1,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: Divider(color: Colors.grey[200], thickness: 1),
                  ),

                  // Item 2: Fortnite
                  _buildOrderItem(
                    iconUrl: 'https://upload.wikimedia.org/wikipedia/commons/0/0e/FortniteLogo.svg', 
                    title: 'Fortnite',
                    price: '\$100.00',
                    quantity: 1,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: Divider(color: Colors.grey[200], thickness: 1),
                  ),

                  const SizedBox(height: 40),

                  // --- TOTAL ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Total',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '\$199.99',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),

      // --- BARRA DE NAVEGACIÓN INFERIOR ---
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        elevation: 10,
        // Aquí defines que solo el primero (Inicio) es azul, el resto gris
        selectedItemColor: primaryBlue,
        unselectedItemColor: Colors.grey,
        currentIndex: 0, // 0 es el primer ícono (Inicio)
        onTap: (index) {
          // Lógica para cambiar de pantalla
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 30), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search, size: 30), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border, size: 30), label: 'Favs'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline, size: 30), label: 'Profile'),
        ],
      ),
    );
  }

  // Widget personalizado para que no repitas código en los juegos
  Widget _buildOrderItem({
    required String iconUrl,
    required String title,
    required String price,
    required int quantity,
  }) {
    return Row(
      children: [
        // Ícono del juego (reemplazar con Image.asset si tienes imágenes locales)
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.grey[800], // Fondo oscuro tipo Roblox en tu imagen
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.gamepad, color: Colors.white, size: 30), // Placeholder
        ),
        const SizedBox(width: 15),
        
        // Texto y Precio
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                price,
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
            ],
          ),
        ),

        // Controles de cantidad (+ 1 -)
        Row(
          children: [
            _buildCircleButton(Icons.add),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                '$quantity',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            _buildCircleButton(Icons.remove),
          ],
        ),
      ],
    );
  }

  // Widget para los botoncitos redondos azules de + y -
  Widget _buildCircleButton(IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: primaryBlue,
        shape: BoxShape.circle,
      ),
      padding: const EdgeInsets.all(4),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }
}