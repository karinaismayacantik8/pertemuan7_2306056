import 'package:flutter/material.dart';

// membuat model
class Product {
  String name;
  int price;
  String imageUrl;

  // constructor
  Product({required this.name, required this.price, required this.imageUrl});
}

void main() {
  runApp(MaterialApp(
    home: ProductPage(),
  ));
}

class ProductPage extends StatefulWidget{
  // create state
  @override
  _ProductPageState createState()=> _ProductPageState();
}

// class state
class _ProductPageState extends State<ProductPage>{
  // inisialisasi var array 
  List<Product> products = [];  // [] artinya array atau lebih dari 1, kalau {} berarti objek atau 1

  // func create data
  void addProduct(Product product){
    setState(() {
      products.add(product); // untuk menambahkan ke var product
    });
  }

  void showForm({Product? product, int? index}){
    // membuat controller name
    TextEditingController nameController =
    TextEditingController(text: product?.name ?? "");
    // membuat controller untk price
    TextEditingController priceController =
    TextEditingController(text: product?.price.toString() ?? "");

    // membuat controller imageUrl
    TextEditingController imageController = 
    TextEditingController(text: product?.imageUrl ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(index == null ? "Tambah Product" : "Edit Product"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Nama Produk"
              ),
            ),
            TextField(
              controller: priceController,
              decoration: InputDecoration(
                labelText: "Harga Produk"
              ),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: imageController,
              decoration: InputDecoration(
                labelText: "Url Gambar"
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            child: Text("Simpan"),
            onPressed: () {
              final newProduct = Product(
                name: nameController.text, 
                price: int.parse(priceController.text),
                imageUrl: imageController.text,
                );
                setState(() {
                  if (index != null){
                    products[index] = newProduct;
                  } else {
                    products.add(newProduct);
                  }
                });
              
              Navigator.pop(context);
            },
          )
        ],
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CRUD Product"),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (_, index) {
         return ListTile(
          leading: Image.network(
            products[index].imageUrl,
            width: 90,
            height: 50,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace)=> Icon(Icons.image),
          ),
          title: Text(products[index].name),
          subtitle: Text("Rp ${products[index].price}"),
          trailing: Row(
            mainAxisSize: .min,
            children: [
              IconButton(
                icon: Icon(Icons.edit),
                onPressed: () => showForm(product: products[index], index: index),
              ),
              IconButton( 
                icon: Icon(Icons.delete),
                onPressed: () {
                  setState(() {
                    products.removeAt(index);
                  });
                },
                )
            ],
          ),
        );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}