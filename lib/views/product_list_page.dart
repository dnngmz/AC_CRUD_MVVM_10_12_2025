import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/product_list_viewmodel.dart';
import 'product_form_page.dart';
import '../widgets/product_item.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductListViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Productos")),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: vm.products.length,
        itemBuilder: (_, i) {
          final p = vm.products[i];
          return ProductItem(
            product: p,
            onEdit: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductFormPage(product: p),
                ),
              );
            },
            onDelete: () async {
              vm.delete(p.id);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProductFormPage(),
            ),
          );
        },
      ),
    );
  }
}