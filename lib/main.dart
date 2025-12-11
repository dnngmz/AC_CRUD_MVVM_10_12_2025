import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/product_list_viewmodel.dart';
import 'viewmodels/product_form_viewmodel.dart';
import 'views/product_list_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductListViewModel()..loadProducts()),
        ChangeNotifierProvider(create: (_) => ProductFormViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProductListPage(),
    );
  }
}