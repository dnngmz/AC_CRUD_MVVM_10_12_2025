import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../viewmodels/product_form_viewmodel.dart';
import '../viewmodels/product_list_viewmodel.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product;

  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _title;
  late TextEditingController _price;
  late TextEditingController _description;
  late TextEditingController _category;
  late TextEditingController _image;

  @override
  void initState() {
    super.initState();

    _title = TextEditingController(text: widget.product?.title ?? "");
    _price = TextEditingController(text: widget.product?.price.toString() ?? "");
    _description = TextEditingController(text: widget.product?.description ?? "");
    _category = TextEditingController(text: widget.product?.category ?? "");
    _image = TextEditingController(text: widget.product?.image ?? "");
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductFormViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? "Agregar Producto" : "Editar Producto"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _title, decoration: const InputDecoration(labelText: "Título")),
              TextFormField(controller: _price, decoration: const InputDecoration(labelText: "Precio")),
              TextFormField(controller: _description, decoration: const InputDecoration(labelText: "Descripción")),
              TextFormField(controller: _category, decoration: const InputDecoration(labelText: "Categoría")),
              TextFormField(controller: _image, decoration: const InputDecoration(labelText: "URL Imagen")),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: vm.isSaving
                    ? null
                    : () async {
                  if (!_formKey.currentState!.validate()) return;

                  final product = Product(
                    id: widget.product?.id ?? 0,
                    title: _title.text,
                    price: double.tryParse(_price.text) ?? 0,
                    description: _description.text,
                    category: _category.text,
                    image: _image.text,
                  );

                  final result = await vm.save(product, edit: widget.product != null);

                  if (!mounted) return;

                  final listVM = Provider.of<ProductListViewModel>(context, listen: false);

                  if (widget.product == null) {
                    listVM.addProduct(result!);
                  } else {
                    listVM.updateProductInList(result!);
                  }

                  Navigator.pop(context);
                },
                child: vm.isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Guardar"),
              )
            ],
          ),
        ),
      ),
    );
  }
}