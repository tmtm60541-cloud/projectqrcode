import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  runApp(const MyApp());
}

class PlaceInfo {
  final String title;
  final String snippet;
  final LatLng position;
  const PlaceInfo(this.title, this.snippet, this.position);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Google Maps'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late GoogleMapController mapController;

  // https://mapstyle.withgoogle.com/
  // Example using a raw JSON string
  final String mapStyleJson = '''[
  {
    "elementType": "geometry",
    "stylers": [
      {
        "color": "#212121"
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
        "color": "#757575"
      }
    ]
  },
  {
    "elementType": "labels.text.stroke",
    "stylers": [
      {
        "color": "#212121"
      }
    ]
  },
  {
    "featureType": "administrative",
    "elementType": "geometry",
    "stylers": [
      {
        "color": "#757575"
      }
    ]
  },
  {
    "featureType": "administrative.country",
    "elementType": "labels.text.fill",
    "stylers": [
      {
        "color": "#9e9e9e"
      }
    ]
  },
  {
    "featureType": "administrative.land_parcel",
    "stylers": [
      {
        "visibility": "off"
      }
    ]
  },
  {
    "featureType": "administrative.locality",
    "elementType": "labels.text.fill",
    "stylers": [
      {
        "color": "#bdbdbd"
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
        "color": "#181818"
      }
    ]
  },
  {
    "featureType": "poi.park",
    "elementType": "labels.text.fill",
    "stylers": [
      {
        "color": "#616161"
      }
    ]
  },
  {
    "featureType": "poi.park",
    "elementType": "labels.text.stroke",
    "stylers": [
      {
        "color": "#1b1b1b"
      }
    ]
  },
  {
    "featureType": "road",
    "elementType": "geometry.fill",
    "stylers": [
      {
        "color": "#2c2c2c"
      }
    ]
  },
  {
    "featureType": "road",
    "elementType": "labels.text.fill",
    "stylers": [
      {
        "color": "#8a8a8a"
      }
    ]
  },
  {
    "featureType": "road.arterial",
    "elementType": "geometry",
    "stylers": [
      {
        "color": "#373737"
      }
    ]
  },
  {
    "featureType": "road.highway",
    "elementType": "geometry",
    "stylers": [
      {
        "color": "#3c3c3c"
      }
    ]
  },
  {
    "featureType": "road.highway.controlled_access",
    "elementType": "geometry",
    "stylers": [
      {
        "color": "#4e4e4e"
      }
    ]
  },
  {
    "featureType": "road.local",
    "elementType": "labels.text.fill",
    "stylers": [
      {
        "color": "#616161"
      }
    ]
  },
  {
    "featureType": "transit",
    "elementType": "labels.text.fill",
    "stylers": [
      {
        "color": "#757575"
      }
    ]
  },
  {
    "featureType": "water",
    "elementType": "geometry",
    "stylers": [
      {
        "color": "#000000"
      }
    ]
  },
  {
    "featureType": "water",
    "elementType": "labels.text.fill",
    "stylers": [
      {
        "color": "#3d3d3d"
      }
    ]
  }
]''';

  final LatLng _center = const LatLng(7.5187188416153115, 99.57879806295585);

  Future<void> _onMapCreated(GoogleMapController controller) async {
    mapController = controller;
  }

  /// สร้างลิงก์ Google Maps จากพิกัด (สแกนแล้วเปิดแอปแผนที่ได้เลย)
  String _generateMapUrl(LatLng position) {
    return 'https://www.google.com/maps/search/?api=1'
        '&query=${position.latitude},${position.longitude}';
  }

  /// สร้างวิดเจ็ต QR code ของสถานที่
  Widget generateQrCode(LatLng position, {double size = 220}) {
    return QrImageView(
      data: _generateMapUrl(position),
      version: QrVersions.auto,
      size: size,
      backgroundColor: Colors.white, // พื้นขาวเพื่อให้สแกนง่าย
      errorCorrectionLevel: QrErrorCorrectLevel.M,
    );
  }

  /// แสดง QR code ใน dialog
  void showPlaceQrDialog(String title, String snippet, LatLng position) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title, textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            generateQrCode(position),
            const SizedBox(height: 12),
            Text(snippet, textAlign: TextAlign.center),
            const SizedBox(height: 4),
            const Text(
              'สแกนเพื่อเปิดตำแหน่งใน Google Maps',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิด'),
          ),
        ],
      ),
    );
  }

  static const LatLng _psuPos = LatLng(7.5187188416153115, 99.57879806295585);
  static const LatLng _airportPos =
  LatLng(7.512611281453871, 99.61534341732121);

  static const List<PlaceInfo> _places = [
    PlaceInfo('PSU Trang', 'มหาวิทยาลัยสงขลานครินทร์ วิทยาเขตตรัง', _psuPos),
    PlaceInfo('Trang Airport', 'สนามบินตรัง', _airportPos),
  ];

  /// แสดงรายการสถานที่ให้เลือก แล้วสร้าง QR ของสถานที่ที่เลือก
  void _showPlacePicker() {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'เลือกสถานที่เพื่อสร้าง QR Code',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            for (final place in _places)
              ListTile(
                leading: const Icon(Icons.place),
                title: Text(place.title),
                subtitle: Text(place.snippet),
                onTap: () {
                  Navigator.pop(sheetContext); // ปิด bottom sheet ก่อน
                  showPlaceQrDialog(place.title, place.snippet, place.position);
                },
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Set<Marker> _createMarker() {
    return {
      Marker(
        markerId: const MarkerId("marker_1"),
        position: _psuPos,
        infoWindow: InfoWindow(
          title: 'PSU Trang',
          snippet: "มหาวิทยาลัยสงขลานครินทร์ วิทยาเขตตรัง",
          onTap: () => showPlaceQrDialog(
            'PSU Trang',
            'มหาวิทยาลัยสงขลานครินทร์ วิทยาเขตตรัง',
            _psuPos,
          ),
        ),
        icon: BitmapDescriptor.defaultMarker,
      ),
      Marker(
        markerId: const MarkerId("marker_2"),
        position: _airportPos,
        infoWindow: InfoWindow(
          title: 'Trang Airport',
          snippet: "สนามบินตรัง",
          onTap: () => showPlaceQrDialog(
            'Trang Airport',
            'สนามบินตรัง',
            _airportPos,
          ),
        ),
        rotation: 90,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueCyan),
      ),
    };
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      // วิดเจ็ตแผนที่หลัก
      body: GoogleMap(
        myLocationEnabled: true, // แสดงจุดสีฟ้าบอกตำแหน่งผู้ใช้
        mapToolbarEnabled: true,
        trafficEnabled: false,
        mapType: MapType.normal, // แสดงรูปแบบแผนที่
        style: mapStyleJson, // Pass the style here directly
        onMapCreated: _onMapCreated,
        initialCameraPosition: CameraPosition(
          target: _center, // กำหนดจุดศูนย์ของแผนที่
          zoom: 15.0,
        ),
        markers: _createMarker(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showPlacePicker,
        icon: const Icon(Icons.qr_code),
        label: const Text('สร้าง QR'),
      ),
    );
  }
}
