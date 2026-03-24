import 'package:flutter/material.dart';

void main() => runApp(const BKMenuApp());

class BKMenuApp extends StatelessWidget {
  const BKMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BK Grid Menu',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const BKMenuScreen(),
    );
  }
}

class BKMenuScreen extends StatelessWidget {
  const BKMenuScreen({super.key});

  // === COLORES OFICIALES BURGER KING ===
  static const bkRed = Color(0xFFD62300);    // Rojo principal
  static const bkCream = Color(0xFFF5EBD7);  // Fondo de pantalla
  static const bkBrown = Color(0xFF502915);  // Texto Título
  static const bkOrange = Color(0xFFF5A623); // Estrellas y acentos

  @override
  Widget build(BuildContext context) {
    // === LISTA DE DATOS (AQUÍ CAMBIAS LAS IMÁGENES Y TEXTOS) ===
    // Hay exactamente 14 elementos para un Grid de 2x7.
    final List<Map<String, dynamic>> menuItems = [
      // 1. FILA 1, COLUMNA 1
      {
        "titulo": "Whopper Clásica",
        "subtitulo": "100% a la parrilla",
        "rating": 5,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/burger%20king.jpg", // <--- CAMBIA ESTA URL
      },
      // 2. FILA 1, COLUMNA 2
      {
        "titulo": "Whopper Doble",
        "subtitulo": "Doble carne, doble sabor",
        "rating": 5,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/productos.jpg",
      },
      // 3. FILA 2, COLUMNA 1
      {
        "titulo": "BK Chicken",
        "subtitulo": "Pollo crujiente clásico",
        "rating": 4,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/polla.jpg",
      },
      // 4. FILA 2, COLUMNA 2
      {
        "titulo": "Stacker XL 3",
        "subtitulo": "Triple carne y queso",
        "rating": 5,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/burger%203.jpg",
      },
      // 5. FILA 3, COLUMNA 1
      {
        "titulo": "Papas Fritas XL",
        "subtitulo": "Crujientes y saladitas",
        "rating": 5,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/wewe.jpg",
      },
      // 6. FILA 3, COLUMNA 2
      {
        "titulo": "Aros de Cebolla",
        "subtitulo": "El complemento perfecto",
        "rating": 3,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/aros%20de%20cebolla.jpg",
      },
      // 7. FILA 4, COLUMNA 1
      {
        "titulo": "King de Pollo",
        "subtitulo": "Sándwich de pollo largo",
        "rating": 4,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/polla%202.jpg",
      },
      // 8. FILA 4, COLUMNA 2
      {
        "titulo": "Crispy Chicken",
        "subtitulo": "Pollo extra crujiente",
        "rating": 4,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/extra%20pollo.jpg",
      },
      // 9. FILA 5, COLUMNA 1
      {
        "titulo": "Nuggets x10",
        "subtitulo": "Con salsa BBQ",
        "rating": 4,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/nuggets%2010x.jpg",
      },
      // 10. FILA 5, COLUMNA 2
      {
        "titulo": "Sundae Chocolate",
        "subtitulo": "Helado cremoso",
        "rating": 5,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/sundae.jpg",
      },
      // 11. FILA 6, COLUMNA 1
      {
        "titulo": "Ensalada Fresh",
        "subtitulo": "Opción ligera",
        "rating": 3,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/ensalada%20bk.jpg",
      },
      // 12. FILA 6, COLUMNA 2
      {
        "titulo": "Hershey's Pie",
        "subtitulo": "Postre helado",
        "rating": 5,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/postre.jpg",
      },
      // 13. FILA 7, COLUMNA 1
      {
        "titulo": "Combo King Jr.",
        "subtitulo": "Para los más peques",
        "rating": 4,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/bk%20junior.jpg",
      },
      // 14. FILA 7, COLUMNA 2
      {
        "titulo": "Malteada Oreo",
        "subtitulo": "Batido cremoso",
        "rating": 5,
        "img": "https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/popo.jpg",
      },
    ];

    return Scaffold(
      backgroundColor: bkCream,
      appBar: AppBar(
        backgroundColor: bkRed,
        elevation: 6,
        centerTitle: true,
        title: const Text(
          "BK GRID MENU (2x7)",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        // === CONFIGURACIÓN DEL GRID (2 COLUMNAS) ===
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,           // 2 Columnas
          childAspectRatio: 0.68,      // Importante: Proporción para que quepan las 7 filas
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: menuItems.length,   // Total 14 elementos
        itemBuilder: (context, index) {
          final item = menuItems[index];
          
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. IMAGEN (Parte superior)
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      item['img'],
                      width: double.infinity,
                      fit: BoxFit.cover,
                      // Imagen por defecto si la URL de GitHub falla
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: bkOrange.withOpacity(0.2),
                        child: const Icon(Icons.fastfood, color: bkOrange, size: 50),
                      ),
                    ),
                  ),
                ),
                
                // 2. CONTENIDO (Parte inferior: Título, Subtítulo y Estrellas)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // FILA 1: Título
                      Text(
                        item['titulo'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: bkBrown,
                        ),
                      ),
                      // FILA 2: Subtítulo
                      Text(
                        item['subtitulo'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 5),
                      // FILA 3: Estrellitas (Rating)
                      Row(
                        children: List.generate(5, (starIndex) {
                          return Icon(
                            starIndex < item['rating'] ? Icons.star : Icons.star_border,
                            color: bkOrange,
                            size: 16,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}