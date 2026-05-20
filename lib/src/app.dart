import 'package:dululu/src/features/products/repository/product_repository.dart';
import 'package:dululu/src/features/products/bloc/products_bloc.dart';
import 'package:dululu/src/features/products/views/products_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DululuApp extends StatelessWidget {
  const DululuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => ProductRepository(),
      child: Builder(
        builder: (context) {
          return BlocProvider(
            create: (_) =>
                ProductsBloc(repository: context.read<ProductRepository>())
                  ..add(const ProductsRequested()),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: const Color(0xFF0E7490),
                  brightness: Brightness.light,
                ),
                scaffoldBackgroundColor: const Color(0xFFF4F7FB),
                useMaterial3: true,
                cardTheme: const CardThemeData(
                  elevation: 0,
                  color: Colors.white,
                  margin: EdgeInsets.zero,
                ),
              ),
              home: const ProductsPage(),
            ),
          );
        },
      ),
    );
  }
}
