class PropertyModel {
  final String id;
  final String titulo;
  final String descripcion;
  final double precio;
  final String ciudad;
  final List<String> imagenes;
  final double calificacion;
  final int resenas;
  final bool mascotas;
  final bool cochera;
  final bool patio;
  final bool pileta;
  final bool wifi;
  final bool aire;

  PropertyModel({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.precio,
    required this.ciudad,
    required this.imagenes,
    required this.calificacion,
    required this.resenas,
    required this.mascotas,
    required this.cochera,
    required this.patio,
    required this.pileta,
    required this.wifi,
    required this.aire,
  });
}