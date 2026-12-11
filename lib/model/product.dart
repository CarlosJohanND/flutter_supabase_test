class Product {
  final int? id;
  final String nombre;
  final String? descripcion;
  final double precio;
  final int stock;
  final DateTime? creadoEn;
  final String? imagenUrl;

  const Product({
    this.id,
    required this.nombre,
    this.descripcion,
    required this.precio,
    required this.stock,
    this.creadoEn,
    this.imagenUrl,
  });

  // Convertir datos de Supabase en un producto
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int?,
      nombre: map['nombre'] as String,
      descripcion: map['descripcion'] as String?,
      precio: (map['precio'] as num).toDouble(),
      stock: map['stock'] as int,
      creadoEn: map['creado_en'] != null
          ? DateTime.parse(map['creado_en'] as String)
          : null,
      imagenUrl: map['imagen_url'] as String?,
    );
  }

  // Convertir un producto en datos para Supabase
  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'stock': stock,
      'imagen_url': imagenUrl,
    };
  }
}
