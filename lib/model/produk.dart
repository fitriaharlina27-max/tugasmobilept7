import 'package:flutter/material.dart';

class Produk {
  String nama;
  Produk(this.nama);
}

class Keranjang extends ChangeNotifier {
  List<Produk> produks = [
    Produk("Laptop"),
    Produk("Keyboard"),
    Produk("Monitor"),
    Produk("Mouse"),
  ];

  List<Produk> _item = [];
  List<Produk> get item => _item;

  int get total => _item.length;

  void tambah(Produk produk) {
    _item.add(produk);
    notifyListeners();
  }

 
  void hapus(Produk produk) {
    _item.remove(produk);
    notifyListeners();
  }

  
  void hapusSemua() {
    _item.clear();
    notifyListeners();
  }
}
