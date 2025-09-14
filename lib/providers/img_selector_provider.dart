import 'package:flutter/material.dart';
import 'package:food/others/flutter_toast.dart';
import 'package:image_picker/image_picker.dart';

class ImgSelectorProvider extends ChangeNotifier {
   List<XFile> images = [];
   List<XFile> get getImages => images;

  Future<void> selectImages({required ImageSource source}) async {
    final imagePicker = ImagePicker();
    try {
      if (ImageSource.gallery == source) {
        final pickedFiles = await imagePicker.pickMultiImage();
        if (pickedFiles.isNotEmpty) {
          images.addAll(pickedFiles);
          notifyListeners();
        } else {
          FlutterToast.showToast("No img selected");
        }
      } else {
        if (source == ImageSource.camera) {
          final pickedFile = await imagePicker.pickImage(source: source);
          if (pickedFile != null) {
            images.add(pickedFile);
            notifyListeners();
          } else {
            FlutterToast.showToast("No img capture");
          }
        }
      }
    } catch (e) {
      FlutterToast.showToast(e.toString());
    }
  }

  void removeAllImages(){
    images.clear();
    notifyListeners();
  }

}
