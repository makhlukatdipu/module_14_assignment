import 'package:flutter/material.dart';
import 'package:api_project/crud/model/productModel.dart';

class productDetails extends StatelessWidget {
  final Data product;

  const productDetails({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.productName ?? "Product Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Center(
              child: Image.network(
                product.img ?? "",
                height: 300,
              ),
            ),

            SizedBox(height: 20),

            Text(
              product.productName ?? "",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text("Quantity: ${product.qty}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
            SizedBox(height: 5),

            Text("Unit Price: \$${product.unitPrice}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
            SizedBox(height: 5),

            Text("Total Price: \$${product.totalPrice}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),

          ],
        ),
      ),
    );
  }
}
