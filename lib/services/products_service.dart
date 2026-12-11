import 'package:flutter_supabase_test/model/product.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductsService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Obtener todos los productos
  Future<List<Product>> getProducts() async {
    final response = await _supabase
        .from('productos')
        .select()
        .order('id', ascending: true);

    return response.map((product) => Product.fromMap(product)).toList();
  }

  // Crear un producto
  Future<void> createProduct(Product product) async {
    await _supabase.from('productos').insert(product.toMap());
  }

  // Actualizar un producto
  Future<void> updateProduct(Product product) async {
    if (product.id == null) {
      throw ArgumentError('El producto no tiene un ID válido.');
    }

    await _supabase
        .from('productos')
        .update(product.toMap())
        .eq('id', product.id!);
  }

  // Eliminar un producto
  Future<void> deleteProduct(int id) async {
    await _supabase.from('productos').delete().eq('id', id);
  }
}
