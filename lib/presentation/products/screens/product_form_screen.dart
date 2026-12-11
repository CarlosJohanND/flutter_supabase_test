import 'package:flutter/material.dart';
import 'package:flutter_supabase_test/model/product.dart';
import 'package:flutter_supabase_test/presentation/header/widgets/app_header.dart';
import 'package:flutter_supabase_test/services/products_service.dart';
import 'package:go_router/go_router.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;

  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();
  final _imageUrlController = TextEditingController();

  final ProductsService _productsService = ProductsService();

  bool _isSaving = false;

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();

    // Cargar información del producto cuando se actualiza
    if (_isEditing) {
      final product = widget.product!;

      _nameController.text = product.nombre;
      _descriptionController.text = product.descripcion ?? '';
      _priceController.text = product.precio.toString();
      _stockController.text = product.stock.toString();
      _imageUrlController.text = product.imagenUrl ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  // Validar el nombre
  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El nombre es obligatorio.';
    }

    if (value.trim().length > 100) {
      return 'El nombre no puede superar los 100 caracteres.';
    }

    return null;
  }

  // Validar el precio
  String? _validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El precio es obligatorio.';
    }

    final price = double.tryParse(value.trim().replaceAll(',', '.'));

    if (price == null) {
      return 'Ingresa un precio válido.';
    }

    if (!price.isFinite || price < 0 || price > 99999999.99) {
      return 'El precio debe estar entre 0 y 99.999.999,99.';
    }

    return null;
  }

  // Validar el stock
  String? _validateStock(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El stock es obligatorio.';
    }

    final stock = int.tryParse(value.trim());

    if (stock == null) {
      return 'Ingresa un número entero.';
    }

    if (stock < 0) {
      return 'El stock no puede ser negativo.';
    }

    return null;
  }

  // Validar la URL de la imagen
  String? _validateImageUrl(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    final uri = Uri.tryParse(value.trim());

    if (uri == null ||
        !uri.isAbsolute ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty) {
      return 'Ingresa una URL válida que comience con http:// o https://.';
    }

    return null;
  }

  // Guardar producto
  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final product = Product(
      id: widget.product?.id,
      nombre: _nameController.text.trim(),
      descripcion: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      precio: double.parse(_priceController.text.trim().replaceAll(',', '.')),
      stock: int.parse(_stockController.text.trim()),
      imagenUrl: _imageUrlController.text.trim().isEmpty
          ? null
          : _imageUrlController.text.trim(),
    );

    try {
      if (_isEditing) {
        await _productsService.updateProduct(product);
      } else {
        await _productsService.createProduct(product);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Producto actualizado correctamente.'
                : 'Producto creado correctamente.',
          ),
        ),
      );

      context.pop(true);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'No se pudo actualizar el producto.'
                : 'No se pudo crear el producto.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  // Campo de texto reutilizable
  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    int? maxLength,
    String? hint,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
      maxLength: maxLength,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(),
        alignLabelWithHint: maxLines > 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppHeader(
        title: _isEditing ? 'Actualizar producto' : 'Crear producto',
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        _isEditing
                            ? 'Actualizar información'
                            : 'Información del producto',
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _isEditing
                            ? 'Modifica los datos del producto seleccionado.'
                            : 'Completa los siguientes campos para registrar un nuevo producto.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 24),

                      _buildField(
                        label: 'Nombre',
                        controller: _nameController,
                        validator: _validateName,
                        maxLength: 100,
                        hint: 'Ej. Teclado mecánico',
                      ),
                      const SizedBox(height: 18),

                      _buildField(
                        label: 'Descripción',
                        controller: _descriptionController,
                        validator: (_) => null,
                        maxLines: 3,
                        hint: 'Descripción del producto (opcional)',
                      ),
                      const SizedBox(height: 18),

                      _buildField(
                        label: 'Precio',
                        controller: _priceController,
                        validator: _validatePrice,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        hint: 'Ej. 150000',
                      ),
                      const SizedBox(height: 18),

                      _buildField(
                        label: 'Stock',
                        controller: _stockController,
                        validator: _validateStock,
                        keyboardType: TextInputType.number,
                        hint: 'Ej. 12',
                      ),
                      const SizedBox(height: 18),

                      _buildField(
                        label: 'URL de imagen',
                        controller: _imageUrlController,
                        validator: _validateImageUrl,
                        keyboardType: TextInputType.url,
                        hint: 'https://ejemplo.com/imagen.jpg',
                      ),
                      const SizedBox(height: 28),

                      FilledButton.icon(
                        onPressed: _isSaving ? null : _saveProduct,
                        icon: _isSaving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.save_outlined),
                        label: Text(
                          _isSaving
                              ? 'Guardando...'
                              : _isEditing
                              ? 'Guardar cambios'
                              : 'Guardar producto',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
