import 'package:flutter/material.dart';
import 'package:pertemuan7/model/produk.dart';
import 'package:pertemuan7/screen/Halaman_produk.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Keranjang(),
      child:MyApp(),
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HalamanProduk() ,
    );
  }
}

