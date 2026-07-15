import 'package:supabase_flutter/supabase_flutter.dart';

import 'storage_services.dart';

class SupabaseStorageServices implements StorageServices {
  final Supabase _supabase = Supabase.instance;

  @override
  String getPublicUrl({required String bucketName, required String imageName}) {
    return _supabase.client.storage
        .from(bucketName)
        .getPublicUrl('images/$imageName');
  }
}
