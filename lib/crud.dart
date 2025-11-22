import 'dart:convert';
import 'dart:ffi';

import 'package:api_project/crud/model/productModel.dart';
import 'package:api_project/crud/productController.dart';
import 'package:api_project/productDetails.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Crud extends StatefulWidget {
  const Crud({super.key});

  @override
  State<Crud> createState() => _CrudState();
}

class _CrudState extends State<Crud> {
  ProductController productController = ProductController();

  @override
  void initState() {
    super.initState();
    fatchData();
  }

  Future fatchData() async {
    await productController.fatchProducts();
    if (mounted) setState(() {});
  }

  productDialog({Data? product}) {
    TextEditingController productNameController = TextEditingController(
      text: product?.productName ?? '',
    );
    TextEditingController productImgController = TextEditingController(
      text: product?.img ?? '',
    );
    TextEditingController productQtyController = TextEditingController(
      text: product?.qty.toString() ?? '',
    );
    TextEditingController productUnitPriceController = TextEditingController(
      text: product?.unitPrice.toString() ?? '',
    );
    TextEditingController productTotalPriceController = TextEditingController(
      text: product?.totalPrice.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(product == null ? 'Add Product' : 'Edit Product'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: productNameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 10),

              TextField(
                controller: productImgController,
                decoration: InputDecoration(
                  labelText: 'Image',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 10),

              TextField(
                controller: productQtyController,
                decoration: InputDecoration(
                  labelText: 'QTY',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 10),

              TextField(
                controller: productUnitPriceController,
                decoration: InputDecoration(
                  labelText: 'Unit Price',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              SizedBox(height: 10),

              TextField(
                controller: productTotalPriceController,
                decoration: InputDecoration(
                  labelText: 'Total Price',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Cancel',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                    ),
                    onPressed: () async {
                      // productController.createProduct(Data(
                      //   productName: productNameController.text,
                      //   img: productImgController.text,
                      //   qty: int.parse(productQtyController.text),
                      //   unitPrice: int.parse(productUnitPriceController.text),
                      //   totalPrice: int.parse(productTotalPriceController.text),
                      // ));

                      // ADD Mode
                      if (product == null) {
                        await productController.createProduct(
                          Data(
                            productName: productNameController.text,
                            img: productImgController.text,
                            qty: int.parse(productQtyController.text),
                            unitPrice: int.parse(
                              productUnitPriceController.text,
                            ),
                            totalPrice: int.parse(
                              productTotalPriceController.text,
                            ),
                          ),
                        );
                      }
                      // EDIT Mode
                      else {
                        await productController.updateProduct(
                          product.sId!,
                          Data(
                            productName: productNameController.text,
                            img: productImgController.text,
                            qty: int.parse(productQtyController.text),
                            unitPrice: int.parse(
                              productUnitPriceController.text,
                            ),
                            totalPrice: int.parse(
                              productTotalPriceController.text,
                            ),
                          ),
                        );
                      }
                      await fatchData();
                      Navigator.pop(context);
                    },
                    child: Text(
                      product == null ? 'Save' : 'Update',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  // Future<void> fatchProduct() async {
  //   final url = Uri.parse('http://35.73.30.144:2008/api/v1/ReadProduct');
  //   final response = await http.get(url);
  //
  //   print(response.statusCode);
  //   print(response.body);
  //
  //   if (response.statusCode == 200) {
  //     final jsonResponse = jsonDecode(response.body);
  //
  //     setState(() {
  //       products = jsonResponse['data'];
  //       isLoading = false;
  //     });
  //   } else {
  //     setState(() {
  //       isLoading = false;
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product from API')),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: productController.isLoading
            ? Center(child: CircularProgressIndicator())
            : GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 6,
                  childAspectRatio: .63,
                ),
                itemCount: productController.products.length,
                itemBuilder: (context, index) {
                  final item = productController.products[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => productDetails(product: item),
                        ),
                      );
                    },
                    child: Card(
                      child: Container(
                        child: Column(
                          children: [
                            // SizedBox(
                            //   height: 180,
                            //   width: double.infinity,
                            //   child: Image.network(
                            //     item.img.toString(),
                            //     fit: BoxFit.cover,
                            //   ),
                            // ),
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              child: Image.network(
                                item.img.toString(),
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              item.productName.toString(),
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'Price: \$${item.unitPrice} | QTY: ${item.qty}',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    productDialog(product: item);
                                  },
                                  icon: Icon(Icons.edit),
                                ),

                                // IconButton(
                                //   onPressed: () async {
                                //     await productController
                                //         .deleteProduct(item.sId.toString())
                                //         .then((value) async {
                                //           // if (value) {
                                //           //   await fatchData();
                                //           //   ScaffoldMessenger.of(
                                //           //     context,
                                //           //   ).showSnackBar(
                                //           //     SnackBar(
                                //           //       content: Text(
                                //           //         'Product Deleted',
                                //           //       ),
                                //           //     ),
                                //           //   );
                                //           // }
                                //           // else {
                                //           //   ScaffoldMessenger.of(
                                //           //     context,
                                //           //   ).showSnackBar(
                                //           //     SnackBar(
                                //           //       content: Text(
                                //           //         'Something Wrong ...!',
                                //           //       ),
                                //           //     ),
                                //           //   );
                                //           // }

                                IconButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        icon: Icon(Icons.delete, size: 50),
                                        iconColor: Colors.red,
                                        title: Text(
                                          'Are You Sure!',
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        content: Text("Do you really want to delete this product?"),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text(
                                              'No',
                                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: () async {
                                              Navigator.pop(context); // First close dialog

                                              bool success = await productController
                                                  .deleteProduct(item.sId.toString());

                                              if (success) {
                                                await fatchData();
                                              } else {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(content: Text("Something went wrong!")),
                                                );
                                              }
                                            },
                                            child: Text(
                                              'Yes',
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.red,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  icon: Icon(Icons.delete),
                                  color: Colors.red,
                                ),

                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          productDialog();
        },
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}
