import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../features/products/domain/enteties/product_size_entity.dart';

class ProductSizeService {
  Supabase client = Supabase.instance;

  ProductSizeService();

  Future<void> addSizes(String productId, List<ProductSizeEntity> sizes) async {
    if (sizes.isEmpty) return;
    final inserts = sizes
        .map((s) => {
              'product_id': productId,
              'size_name': s.sizeName,
              'price': s.price,
            })
        .toList();
    await client.client.from('product_sizes').insert(inserts);
  }

  Future<void> deleteSize(ProductSizeEntity size) async {
    await client.client
        .from('product_sizes')
        .delete()
        .eq('product_id', size.productId!)
        .eq('size_name', size.sizeName);
  }
}
