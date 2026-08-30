import 'package:flutter/material.dart';

class PropertyDetailPage extends StatelessWidget {
  const PropertyDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [

          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                "https://images.unsplash.com/photo-1568605114967-8130f3a36994",
                fit: BoxFit.cover,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.favorite_border),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.share),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Casa Moderna",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: const [

                      Icon(Icons.star,color: Colors.amber),

                      SizedBox(width:5),

                      Text(
                        "4.8",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      SizedBox(width:5),

                      Text("(25 reseñas)"),
                    ],
                  ),

                  const SizedBox(height:12),

                  const Row(
                    children: [

                      Icon(Icons.location_on,color: Colors.red),

                      SizedBox(width:5),

                      Text("Palermo, Buenos Aires"),
                    ],
                  ),

                  const SizedBox(height:20),

                  const Text(
                    "\$450.000 / mes",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),

                  const SizedBox(height:30),

                  const Text(
                    "Características",
                    style: TextStyle(
                      fontSize:22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height:15),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: const [

                      Chip(label: Text("🏠 Casa")),
                      Chip(label: Text("🛏 3 Habitaciones")),
                      Chip(label: Text("🛁 2 Baños")),
                      Chip(label: Text("🚗 Cochera")),
                      Chip(label: Text("🐶 Mascotas")),
                      Chip(label: Text("🌳 Patio")),

                    ],
                  ),

                  const SizedBox(height:30),

                  const Text(
                    "Descripción",
                    style: TextStyle(
                      fontSize:22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height:10),

                  const Text(
                    "Hermosa casa moderna ubicada en Palermo. "
                    "Cuenta con ambientes amplios, jardín, patio y cochera. "
                    "Ideal para familias y acepta mascotas.",
                    style: TextStyle(
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height:30),

                  const Text(
                    "Servicios",
                    style: TextStyle(
                      fontSize:22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height:15),

                  const ListTile(
                    leading: Icon(Icons.wifi),
                    title: Text("Wifi"),
                  ),

                  const ListTile(
                    leading: Icon(Icons.pool),
                    title: Text("Pileta"),
                  ),

                  const ListTile(
                    leading: Icon(Icons.local_fire_department),
                    title: Text("Parrilla"),
                  ),

                  const ListTile(
                    leading: Icon(Icons.ac_unit),
                    title: Text("Aire acondicionado"),
                  ),

                  const SizedBox(height:30),

                  const Text(
                    "Dueño",
                    style: TextStyle(
                      fontSize:22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height:15),

                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.person),
                      ),
                      title: const Text("Juan Pérez"),
                      subtitle: const Text("Dueño verificado"),
                      trailing: ElevatedButton(
                        onPressed: () {},
                        child: const Text("Contactar"),
                      ),
                    ),
                  ),

                  const SizedBox(height:30),

                  const Text(
                    "Reseñas",
                    style: TextStyle(
                      fontSize:22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height:15),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [

                          Text(
                            "⭐⭐⭐⭐⭐",
                            style: TextStyle(fontSize:18),
                          ),

                          SizedBox(height:8),

                          Text(
                            "Excelente propiedad, muy recomendable.",
                          ),

                          SizedBox(height:8),

                          Text(
                            "Florencia • hace 3 días",
                            style: TextStyle(color: Colors.grey),
                          ),

                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height:120),

                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity,60),
            ),
            child: const Text(
              "Contactar propietario",
              style: TextStyle(fontSize:18),
            ),
          ),
        ),
      ),
    );
  }
}