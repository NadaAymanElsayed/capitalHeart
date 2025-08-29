import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:html';


class MapIframe extends StatelessWidget {
  const MapIframe({super.key});

  @override
  Widget build(BuildContext context) {
    // Register view only on web
    if (kIsWeb) {
      // ignore: undefined_prefixed_name
      ui.platformViewRegistry.registerViewFactory(
        'map-iframe',
            (int viewId) {
          final iframe = IFrameElement()
            ..src =
                "https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3453.366520241231!2d31.3366903!3d30.055026800000004!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x14583f51144f9cf3%3A0x1c85f20846c556f2!2sI%20BUSINESS%20park%20new%20capital!5e0!3m2!1sen!2seg!4v1756287144831!5m2!1sen!2seg"
            ..style.border = '0'
            ..style.width = '100%'
            ..style.height = '100%';

          return iframe;
        },
      );
    }

    return HtmlElementView(viewType: 'map-iframe');
  }
}







