import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:protein_project/constant.dart';
import 'package:protein_project/models/Basket.dart';
import 'package:protein_project/models/Product.dart';
import 'package:protein_project/providers/StoreProvider.dart';
import 'package:provider/provider.dart';

class Productitem extends StatefulWidget {
  final Product product;
  const Productitem({required this.product, super.key});

  @override
  State<Productitem> createState() => _ProductitemState();
}

class _ProductitemState extends State<Productitem> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    final productProvider = context.watch<Storeprovider>();
    return (Dismissible(
      key: ValueKey(widget.product.id),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) async {
        await productProvider.deleteProduct(widget.product);
        setState(() {});

        print('${widget.product.name} silindi');
      },
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            image: DecorationImage(
              image:
                  widget.product.imageUrl == null ||
                      widget.product.imageUrl.isEmpty
                  ? const AssetImage('assets/images/download.png')
                        as ImageProvider
                  : NetworkImage(
                      '${Constant.photoUrl}/proteins/${widget.product.imageUrl}',
                    ),
            ),
          ),
        ),
        title: Text(widget.product.name),
        trailing: Consumer<Storeprovider>(
          builder: (context, provider, _) {
            final isClicked = productProvider.isProductInBasket(widget.product);

            if (isClicked == false) {
              return GestureDetector(
                child: Icon(Icons.shopping_basket_rounded, color: Colors.green),
                onTap: () async {
                  setState(() {
                    isChecked = true;
                  });
                  await productProvider.addProduct(widget.product);
                },
              );
            } else if (isClicked || isChecked == false) {
              return Icon(Icons.check, color: Colors.blue);
            }
            return Icon(Icons.check);
          },
        ),
      ),
    ));
  }
}
