import 'package:flutter/material.dart';
import '../widgets/image_picker_card.dart';
import 'dart:io';
import '../services/image_service.dart';

class PublishPage extends StatefulWidget {
  const PublishPage({super.key});

  @override
  State<PublishPage> createState() => _PublishPageState();
}

class _PublishPageState extends State<PublishPage> {
  final _formKey = GlobalKey<FormState>();

  final tituloController = TextEditingController();
  final descripcionController = TextEditingController();
  final precioController = TextEditingController();
  final provinciaController = TextEditingController();
  final ciudadController = TextEditingController();
  final barrioController = TextEditingController();

  final ImageService imageService = ImageService();

  File? imagenPrincipal;

  String tipoAlquiler = "Por mes";

  bool mascotas = false;
  bool cochera = false;
  bool patio = false;
  bool pileta = false;
  bool wifi = false;
  bool aire = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Publicar propiedad"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Fotos",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [

                    ImagePickerCard(
                      image: imagenPrincipal,
                     onTap: () async {
                      final imagen = await imageService.seleccionarImagen();

                      if (imagen != null) {
                        setState(() {
                          imagenPrincipal = imagen;
                       });
                    }
                  },
                ),

                    const SizedBox(width: 15),

                    Container(
                      width: 110,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.image,
                        size: 40,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Container(
                      width: 110,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.image,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Información",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: tituloController,
                decoration: const InputDecoration(
                  labelText: "Título",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: descripcionController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Descripción",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: precioController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Precio",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Tipo de alquiler",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: tipoAlquiler,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                items: const [

                  DropdownMenuItem(
                    value: "Por día",
                    child: Text("Por día"),
                  ),

                  DropdownMenuItem(
                    value: "Por semana",
                    child: Text("Por semana"),
                  ),

                  DropdownMenuItem(
                    value: "Por mes",
                    child: Text("Por mes"),
                  ),

                  DropdownMenuItem(
                    value: "Venta",
                    child: Text("Venta"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    tipoAlquiler = value!;
                  });
                },
              ),

              const SizedBox(height: 30),

              const Text(
                "Ubicación",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: provinciaController,
                decoration: const InputDecoration(
                  labelText: "Provincia",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: ciudadController,
                decoration: const InputDecoration(
                  labelText: "Ciudad",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: barrioController,
                decoration: const InputDecoration(
                  labelText: "Barrio",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Características",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SwitchListTile(
                title: const Text("Mascotas permitidas"),
                value: mascotas,
                onChanged: (v) {
                  setState(() {
                    mascotas = v;
                  });
                },
              ),

              SwitchListTile(
                title: const Text("Cochera"),
                value: cochera,
                onChanged: (v) {
                  setState(() {
                    cochera = v;
                  });
                },
              ),

              SwitchListTile(
                title: const Text("Patio"),
                value: patio,
                onChanged: (v) {
                  setState(() {
                    patio = v;
                  });
                },
              ),

              SwitchListTile(
                title: const Text("Pileta"),
                value: pileta,
                onChanged: (v) {
                  setState(() {
                    pileta = v;
                  });
                },
              ),

              SwitchListTile(
                title: const Text("Wifi"),
                value: wifi,
                onChanged: (v) {
                  setState(() {
                    wifi = v;
                  });
                },
              ),

              SwitchListTile(
                title: const Text("Aire acondicionado"),
                value: aire,
                onChanged: (v) {
                  setState(() {
                    aire = v;
                  });
                },
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Próximamente conectado con Firebase",
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "Publicar propiedad",
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}