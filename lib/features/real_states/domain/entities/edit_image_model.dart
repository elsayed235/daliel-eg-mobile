import 'dart:io';
import 'package:flutter_tdd/features/real_states/data/models/image_model/image_model.dart';

class EditImageModel {
  List<ImageModel> existedItems;
  List<File> addedItems;

  EditImageModel({
    required this.existedItems,
    required this.addedItems,
  });
}