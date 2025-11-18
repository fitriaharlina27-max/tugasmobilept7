import 'package:flutter/material.dart';
import 'package:pertemuan7/model/produk.dart';
import 'package:pertemuan7/screen/Halaman_keranjang.dart';
import 'package:provider/provider.dart';

class HalamanProduk extends StatelessWidget {
  const HalamanProduk({super.key});

  @override
  Widget build(BuildContext context) {
    final produks = context.watch<Keranjang>().produks;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text('katalog produk'),
        centerTitle: true,
        actions: [
          Consumer<Keranjang>(
            builder: (context, value, child) {
              return Badge(
                label: Text('${value.total}'),
                isLabelVisible: value.total > 0,
                child: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HalamanKeranjang()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: produks.length,
        itemBuilder: (context, index) {
          final item = produks[index];
          return Card(
            child: ListTile(
              title: Text(item.nama),
              trailing: IconButton(
                onPressed: () {
                  Provider.of<Keranjang>(context, listen: false).tambah(item);
                },
                icon: Icon(Icons.add_shopping_cart),
              ),
            ),
          );
        },
      ),
    );
  }
}
