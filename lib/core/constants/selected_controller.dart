import 'dart:io';

class SelectedIdController {
  static String? merchantType;
  static String? categoryId;
  static String? cityId;
  static String? merchantPhone;
  static String? merchantantId;
  static File? file;

  static void clear() {
    merchantType = null;
    categoryId = null;
    merchantantId = null;
    merchantPhone = null;
  }
}
