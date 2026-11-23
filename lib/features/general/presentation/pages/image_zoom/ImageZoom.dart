// ignore_for_file: always_declare_return_types

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

@RoutePage(name: 'ImageZoomRoute')
class ImageZoom extends StatefulWidget {
  final List<String> images;
  final int position;

  const ImageZoom({super.key, required this.images, required this.position});

  @override
  // ignore: library_private_types_in_public_api
  _ImageZoomState createState() => _ImageZoomState();
}

class _ImageZoomState extends State<ImageZoom> {
  final ValueNotifier _notifier = ValueNotifier<int>(0);
  late PageController _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: widget.position);
    super.initState();
  }

  _setChangeImage(index) {
    _notifier.value = index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: InkWell(
          child: const Icon(
            Icons.arrow_back_ios,
            size: 25,
            color: Colors.white,
          ),
          onTap: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: PageView(
        controller: _controller,
        onPageChanged: _setChangeImage,
        children: List.generate(widget.images.length, (index) {
          return Container(
            alignment: Alignment.center,
            child: PhotoView(
              backgroundDecoration: const BoxDecoration(
                color: Colors.black87,
              ),
              imageProvider: NetworkImage(
                widget.images[index].contains("https")
                    ? widget.images[index]
                    : widget.images[index].replaceAll("http", "https"),
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _notifier.dispose();
    super.dispose();
  }
}
