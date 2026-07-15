import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/selected_controller.dart';
import '../cubits/cart_cubit/cart_cubit.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.read<CartCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text("السلة")),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoaded) {
            if (state.items.isEmpty) {
              return const Center(child: Text("السلة فارغة"));
            }

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      final item = state.items[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: item.image != null
                                ? NetworkImage(item.image!)
                                : const AssetImage('assets/images/image.png')
                                    as ImageProvider,
                          ),
                          title: Text(item.productName +
                              (item.sizeName != null
                                  ? " (${item.sizeName})"
                                  : "")),
                          subtitle: Text("السعر: ${item.unitPrice}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () {
                                  cartCubit.updateQuantity(
                                    item.productId,
                                    sizeId: item.sizeId,
                                    newQty: item.quantity - 1,
                                  );
                                },
                              ),
                              Text("${item.quantity}"),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () {
                                  cartCubit.updateQuantity(
                                    item.productId,
                                    sizeId: item.sizeId,
                                    newQty: item.quantity + 1,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "الإجمالي: ${state.total}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.right,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: () {
                          _sendOrderViaWhatsApp(state);
                        },
                        icon: const Icon(Icons.send),
                        label: const Text("إرسال الطلب عبر واتس آب"),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  void _sendOrderViaWhatsApp(CartLoaded state) {
    final buffer = StringBuffer();
    buffer.writeln("طلب جديد:");
    for (var item in state.items) {
      buffer.writeln(
        "${item.productName}${item.sizeName != null ? ' (${item.sizeName}) ' : ''}"
        " × ${item.quantity} = ${item.totalPrice} ",
      );
    }
    buffer.writeln("الإجمالي: ${state.total}");

    final encodedMessage = Uri.encodeComponent(buffer.toString());
    final phone = SelectedIdController.merchantPhone ?? "01064295881";
    final url = "https://wa.me/2$phone?text=$encodedMessage";

    launchUrl(Uri.parse(url));
  }
}
