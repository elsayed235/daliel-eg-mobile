// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/loading_helper.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/features/general/domain/entities/location_entity.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/LocationAddressImports.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/location_cubit/location_cubit.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:location/location.dart';
import 'package:location_utils/geocoder.dart';
import 'package:permission_handler/permission_handler.dart' as permission_handler;
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../features/auth/presentation/widgets/BuildVisitor.dart';
import '../http/generic_http/api_names.dart';

@lazySingleton
class Utilities {

  String formatDate(DateTime date){
    DateFormat formatter = DateFormat.yMd();
    return formatter.format(date);
  }

  void onLocationClick(BuildContext context, LocationCubit locationCubit) async {
    getIt<LoadingHelper>().showLoadingDialog();
    var loc = await getIt<Utilities>().getCurrentLocation(context);
    locationCubit.onLocationUpdated(
      LocationEntity(
        lat: loc?.latitude ?? 31.4175,
        lng: loc?.longitude ?? 31.8144,
        address: "",
      ),
    );
    EasyLoading.dismiss();
    Navigator.of(context).push(
      CupertinoPageRoute(
        builder: (cxt) =>
            BlocProvider.value(
              value: locationCubit,
              child: const LocationAddress(),
            ),
      ),
    );
  }


  void navigateToMapWithDirections(String destinationLatitude,
      String destinationLongitude) async {
    final url =
        'https://www.google.com/maps/dir/?api=1&destination=$destinationLatitude,$destinationLongitude';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<String> getAddress(LatLng latLng, BuildContext context) async {
    var deviceModel = context.read<DeviceCubit>().state.model;
    var addresses = await Geocoder.google(
      ApiNames.geoCodeAuthKey,
      language: deviceModel.locale.languageCode,
    ).findAddressesFromCoordinates(Coordinates(latLng.latitude, latLng.longitude));
    var address = addresses.firstOrNull;
    return address?.addressLine ?? "";
  }


  Future<LocationData?> getCurrentLocation(BuildContext context,
      {bool? showLoader = true}) async {
    if (showLoader == true) getIt<LoadingHelper>().showLoadingDialog();
    Location location = Location();
    bool serviceEnabled;
    PermissionStatus permissionGranted;
    LocationData loc;
    serviceEnabled = await location.serviceEnabled();
    if (serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        if (showLoader == true) getIt<LoadingHelper>().dismissDialog();
        return null;
      }
    } else {
      getIt<LoadingHelper>().dismissDialog();
      AppSnackBar.showWarningSnackBar(
        message: Translate
            .of(context)
            .openLocationToContinue,
      );
      return null;
    }
    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        getIt<LoadingHelper>().dismissDialog();
        return null;
      }
    }
    loc = await location.getLocation();
    getIt<LoadingHelper>().dismissDialog();
    return loc;
  }



  Future<List<File>> getImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> result = await picker.pickMultiImage();
    List<File> files = result.map((e) => File(e.path)).toList();
    return files;
  }

  static const List<CropAspectRatioPreset> _cropPresets = [
    CropAspectRatioPreset.square,
    CropAspectRatioPreset.ratio3x2,
    CropAspectRatioPreset.original,
    CropAspectRatioPreset.ratio4x3,
    CropAspectRatioPreset.ratio16x9,
  ];

  Future<File?> getImageFile(BuildContext context) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedFile.path,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Cropper',
            toolbarColor: Colors.deepOrange,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
            aspectRatioPresets: _cropPresets,
          ),
          IOSUiSettings(
            title: 'Cropper',
            aspectRatioPresets: _cropPresets,
          ),
          WebUiSettings(
            context: context,
          ),
        ],
      );
      return File(croppedFile!.path);
    }
    return null;
  }


  String convertDigitsToLatin(String s) {
    var sb = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      switch (s[i]) {
      //Arabic digits
        case '\u0660':
          sb.write('0');
          break;
        case '\u0661':
          sb.write('1');
          break;
        case '\u0662':
          sb.write('2');
          break;
        case '\u0663':
          sb.write('3');
          break;
        case '\u0664':
          sb.write('4');
          break;
        case '\u0665':
          sb.write('5');
          break;
        case '\u0666':
          sb.write('6');
          break;
        case '\u0667':
          sb.write('7');
          break;
        case '\u0668':
          sb.write('8');
          break;
        case '\u0669':
          sb.write('9');
          break;
        default:
          sb.write(s[i]);
          break;
      }
    }
    return sb.toString();
  }

 static void lunchUrl (String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      AppSnackBar.showSimpleToast(msg: Translate.s.cant_open_link,);
    }

  }

  void launchFacebook(String username, BuildContext context) async {
    final url = username;
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        AppSnackBar.showSimpleToast(msg: Translate
            .of(context)
            .errorLunchFacebook,
          type: ToastType.error
        );
        throw 'Could not launch $url';
      }
    } catch (e) {
      print('Error launching Facebook: $e');
      // Handle error
    }
  }

  void launchInstagram(String username, BuildContext context) async {
    final url = "https://www.instagram.com/$username";
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        AppSnackBar.showSimpleToast(msg: Translate
            .of(context)
            .errorLunchInstagram,
          type: ToastType.error);
        throw 'Could not launch $url';
      }
    } catch (e) {
      print('Error launching Instagram: $e');
      // Handle error
    }
  }

  void launchYouTube(String channelId, BuildContext context) async {
    final url = "https://www.youtube.com/channel/$channelId";

    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        AppSnackBar.showSimpleToast(msg: Translate
            .of(context)
            .errorLunchYoutube,
        type: ToastType.error);
        throw 'Could not launch $url';
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error launching YouTube: $e');
      }
      // Handle error
    }
  }

  void launchSnapchat(String username, BuildContext context) async {
    final url = "https://www.snapchat.com/add/$username";
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        AppSnackBar.showSimpleToast(msg: Translate
            .of(context)
            .errorLunchSnapChat,
        type: ToastType.error);
        throw 'Could not launch $url';
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error launching Snapchat: $e');
      }
      // Handle error
    }
  }

  void launchTwitter(String username, BuildContext context) async {
    final url = "https://twitter.com/$username";
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        AppSnackBar.showSimpleToast(msg: Translate
            .of(context)
            .errorLunchTwitter,
        type: ToastType.error);
        throw 'Could not launch $url';
      }
    } catch (e) {
      print('Error launching Twitter: $e');
      // Handle error
    }
  }


  void launchPhoneCall(String phoneNumber, BuildContext context) async {
    String url = 'tel:$phoneNumber';

    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        AppSnackBar.showSimpleToast(msg: Translate
            .of(context)
            .errorLunchPhone);
        throw 'Could not launch $url';
      }
    } catch (e) {
      print('Error launching phone call: $e');
      // Handle error
    }
  }

  void navigateToMapWithDirection({required double lat, required double lon}) async {
    final url = 'https://www.google.com/maps/search/?api=1&query=$lat,$lon';
    if (await canLaunch(url)) {
      await launchUrlString(url);
    } else {
      throw 'Could not launch $url';
    }
  }


  // Future<String?>? getAddress(context, double lat, double lng) async {
  //   String _host = 'https://maps.google.com/maps/api/geocode/json';
  //   final url = '$_host?key=AIzaSyDV1H2CcIYVHXtndUp8w_tu79A5OgLoAFU&language=en&latlng=$lat,$lng';
  //   print(url);
  //   var response = await dio.Dio().get(url);
  //   print(response);
  //
  //   if(response.statusCode == 200) {
  //     Map data = jsonDecode(response.data);
  //     String formattedAddress = data["results"][0]["formatted_address"];
  //     print("response ==== $formattedAddress");
  //     return formattedAddress;
  //   } else {
  //     return null;
  //   }
  //   }

  void launchWhatsApp({
    required String phone,
    String? message,
  }) async {
    // Encode message text if provided
    String encodedMessage = '';
    if (message != null && message.isNotEmpty) {
      encodedMessage = Uri.encodeComponent(message);
    }
    // Construct WhatsApp URL
    String url = 'https://api.whatsapp.com/send?phone=+2$phone';
    if (encodedMessage.isNotEmpty) {
      url += '&text=$encodedMessage';
    }
    // Launch WhatsApp using url_launcher
    try {
      await launch(url);
    } catch (e) {
      print('Error launching WhatsApp: $e');
      // Handle error
    }
  }

  static void showAuthDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return const BuildVisitor();
      },
    );
  }


}
