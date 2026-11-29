import 'package:flutter/material.dart' show Brightness;
class MapStyle{
  static var server = [
    {
      "elementType": "geometry",
      "stylers": [
        {
          "color": "#f5f5f5"
        }
      ]
    },
    {
      "elementType": "labels.icon",
      "stylers": [
        {
          "visibility": "off"
        }
      ]
    },
    {
      "elementType": "labels.text.fill",
      "stylers": [
        {
          "color": "#616161"
        }
      ]
    },
    {
      "elementType": "labels.text.stroke",
      "stylers": [
        {
          "color": "#f5f5f5"
        }
      ]
    },
    {
      "featureType": "administrative.land_parcel",
      "elementType": "labels.text.fill",
      "stylers": [
        {
          "color": "#bdbdbd"
        }
      ]
    },
    {
      "featureType": "poi",
      "elementType": "geometry",
      "stylers": [
        {
          "color": "#eeeeee"
        }
      ]
    },
    {
      "featureType": "poi",
      "elementType": "labels.text.fill",
      "stylers": [
        {
          "color": "#757575"
        }
      ]
    },
    {
      "featureType": "poi.park",
      "elementType": "geometry",
      "stylers": [
        {
          "color": "#e5e5e5"
        }
      ]
    },
    {
      "featureType": "poi.park",
      "elementType": "labels.text.fill",
      "stylers": [
        {
          "color": "#9e9e9e"
        }
      ]
    },
    {
      "featureType": "road",
      "elementType": "geometry",
      "stylers": [
        {
          "color": "#ffffff"
        }
      ]
    },
    {
      "featureType": "road.arterial",
      "elementType": "labels.text.fill",
      "stylers": [
        {
          "color": "#ffffff"
        }
      ]
    },
    {
      "featureType": "road.highway",
      "elementType": "geometry",
      "stylers": [
        {
          "color": "#ffffff"
        }
      ]
    },
    {
      "featureType": "road.highway",
      "elementType": "labels.text.fill",
      "stylers": [
        {
          "color": "#ffffff"
        }
      ]
    },
    {
      "featureType": "road.local",
      "elementType": "labels.text.fill",
      "stylers": [
        {
          "color": "#ffffff"
        }
      ]
    },
    {
      "featureType": "transit.line",
      "elementType": "geometry",
      "stylers": [
        {
          "color": "#ffffff"
        }
      ]
    },
    {
      "featureType": "transit.station",
      "elementType": "geometry",
      "stylers": [
        {
          "color": "#eeeeee"
        }
      ]
    },
    {
      "featureType": "water",
      "elementType": "geometry",
      "stylers": [
        {
          "color": "#CEE1E7"
        }
      ]
    },
    {
      "featureType": "water",
      "elementType": "labels.text.fill",
      "stylers": [
        {
          "color": "#ffffff"
        }
      ]
    }
  ];
}


/// Explore-map style: warm cream canvas, green parks, blue water, white
/// streets, soft yellow main roads; business POIs hidden so the
/// app's own markers stand out.
class ExploreMapStyle {
  ExploreMapStyle._();

  static const json = '''
[
  {"elementType":"geometry","stylers":[{"color":"#faf5ea"}]},
  {"elementType":"labels.text.fill","stylers":[{"color":"#5f5a52"}]},
  {"elementType":"labels.text.stroke","stylers":[{"color":"#fffdf8"},{"weight":3}]},
  {"featureType":"administrative","elementType":"geometry.stroke","stylers":[{"color":"#e2d9c6"}]},
  {"featureType":"administrative.land_parcel","stylers":[{"visibility":"off"}]},
  {"featureType":"landscape","elementType":"geometry","stylers":[{"color":"#faf5ea"}]},
  {"featureType":"landscape.man_made","elementType":"geometry.fill","stylers":[{"color":"#f6efe0"}]},
  {"featureType":"landscape.man_made","elementType":"geometry.stroke","stylers":[{"visibility":"off"}]},
  {"featureType":"landscape.natural","elementType":"geometry","stylers":[{"color":"#eef2df"}]},
  {"featureType":"poi","elementType":"labels.icon","stylers":[{"visibility":"off"}]},
  {"featureType":"poi.business","stylers":[{"visibility":"off"}]},
  {"featureType":"poi.medical","stylers":[{"visibility":"off"}]},
  {"featureType":"poi","elementType":"geometry","stylers":[{"color":"#f3ecdc"}]},
  {"featureType":"poi.park","elementType":"geometry","stylers":[{"color":"#cfe6c0"}]},
  {"featureType":"poi.park","elementType":"labels.text.fill","stylers":[{"color":"#4f8a47"}]},
  {"featureType":"poi.sports_complex","elementType":"geometry","stylers":[{"color":"#d7ebcb"}]},
  {"featureType":"road","elementType":"geometry.fill","stylers":[{"color":"#ffffff"}]},
  {"featureType":"road","elementType":"geometry.stroke","stylers":[{"color":"#ebe2cf"}]},
  {"featureType":"road","elementType":"labels.icon","stylers":[{"visibility":"off"}]},
  {"featureType":"road.arterial","elementType":"labels.text.fill","stylers":[{"color":"#7a7368"}]},
  {"featureType":"road.highway","elementType":"geometry.fill","stylers":[{"color":"#fde7b4"}]},
  {"featureType":"road.highway","elementType":"geometry.stroke","stylers":[{"color":"#f2cf86"}]},
  {"featureType":"road.highway","elementType":"labels.text.fill","stylers":[{"color":"#8a6431"}]},
  {"featureType":"road.local","elementType":"labels.text.fill","stylers":[{"color":"#a39b8e"}]},
  {"featureType":"transit","stylers":[{"visibility":"off"}]},
  {"featureType":"water","elementType":"geometry","stylers":[{"color":"#acd6f2"}]},
  {"featureType":"water","elementType":"labels.text.fill","stylers":[{"color":"#4f86ad"}]}
]
''';

  /// The same map in dark mode: the cream canvas becomes the app's dark
  /// surface, roads stay a step lighter than the land so they still read, and
  /// business POIs are hidden exactly as in the light style, so the brand
  /// markers remain the brightest thing on screen.
  static const jsonDark = '''
[
  {"elementType":"geometry","stylers":[{"color":"#17181c"}]},
  {"elementType":"labels.text.fill","stylers":[{"color":"#9aa0ab"}]},
  {"elementType":"labels.text.stroke","stylers":[{"color":"#101114"},{"weight":3}]},
  {"featureType":"administrative","elementType":"geometry.stroke","stylers":[{"color":"#2b2d33"}]},
  {"featureType":"administrative.land_parcel","stylers":[{"visibility":"off"}]},
  {"featureType":"landscape","elementType":"geometry","stylers":[{"color":"#17181c"}]},
  {"featureType":"landscape.man_made","elementType":"geometry.fill","stylers":[{"color":"#1c1e23"}]},
  {"featureType":"landscape.man_made","elementType":"geometry.stroke","stylers":[{"visibility":"off"}]},
  {"featureType":"landscape.natural","elementType":"geometry","stylers":[{"color":"#191d1a"}]},
  {"featureType":"poi","elementType":"labels.icon","stylers":[{"visibility":"off"}]},
  {"featureType":"poi.business","stylers":[{"visibility":"off"}]},
  {"featureType":"poi.medical","stylers":[{"visibility":"off"}]},
  {"featureType":"poi","elementType":"geometry","stylers":[{"color":"#1d1f24"}]},
  {"featureType":"poi.park","elementType":"geometry","stylers":[{"color":"#1d2a1f"}]},
  {"featureType":"poi.park","elementType":"labels.text.fill","stylers":[{"color":"#6e9168"}]},
  {"featureType":"poi.sports_complex","elementType":"geometry","stylers":[{"color":"#1f2b22"}]},
  {"featureType":"road","elementType":"geometry.fill","stylers":[{"color":"#2a2d34"}]},
  {"featureType":"road","elementType":"geometry.stroke","stylers":[{"color":"#1f2127"}]},
  {"featureType":"road","elementType":"labels.icon","stylers":[{"visibility":"off"}]},
  {"featureType":"road.arterial","elementType":"labels.text.fill","stylers":[{"color":"#9aa0ab"}]},
  {"featureType":"road.highway","elementType":"geometry.fill","stylers":[{"color":"#3a3027"}]},
  {"featureType":"road.highway","elementType":"geometry.stroke","stylers":[{"color":"#4a3b2b"}]},
  {"featureType":"road.highway","elementType":"labels.text.fill","stylers":[{"color":"#d2a36a"}]},
  {"featureType":"road.local","elementType":"labels.text.fill","stylers":[{"color":"#7d828c"}]},
  {"featureType":"transit","stylers":[{"visibility":"off"}]},
  {"featureType":"water","elementType":"geometry","stylers":[{"color":"#10222e"}]},
  {"featureType":"water","elementType":"labels.text.fill","stylers":[{"color":"#5a86a1"}]}
]
''';

  /// The style for the theme currently in use.
  static String forBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? jsonDark : json;
}
