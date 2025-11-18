import 'package:flutter/material.dart';
import 'package:pertemuan7/model/produk.dart';
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigoAccent,
        title: Text('Katalog Keranjang'),
        centerTitle: true,
        actions: [
          // Tombol untuk menghapus semua item dari keranjang
          IconButton(
            icon: Icon(Icons.delete_forever, color: Colors.white),
            onPressed: () {
              // Konfirmasi penghapusan semua item
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('Hapus Semua Item?'),
                    content: Text('Apakah Anda yakin ingin menghapus semua item dari keranjang?'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          
                          Provider.of<Keranjang>(context, listen: false).hapusSemua();
                          Navigator.of(context).pop();
                        },
                        child: Text('YA'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text('TIDAK'),
                      ),
                    ],
                  );
                },
              );
            },
          )
        ],
      ),
      body: Consumer<Keranjang>(
        builder: (context, value, child) {
          
          if (value.item.isEmpty) {
            return Center(child: Text('Keranjang masih kosong'));
          }

          return ListView.builder(
            itemCount: value.item.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: Text(value.item[index].nama),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      
                      value.hapus(value.item[index]);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
