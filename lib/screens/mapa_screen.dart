import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:qr_scan/models/scan_model.dart';

class MapaScreen extends StatefulWidget {
  const MapaScreen({Key? key}) : super(key: key);

  @override
  State<MapaScreen> createState() => _MapaScreenState();
  
}
class _MapaScreenState extends State<MapaScreen> {
  final Completer<GoogleMapController> _controller = Completer();

  // ← Aquí es donde debe estar
  MapType _currentMapType = MapType.normal;

  Future<void> _goToInitialPosition(CameraPosition puntoInicial) async {
    final GoogleMapController controller = await _controller.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(puntoInicial),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ScanModel scan = 
        ModalRoute.of(context)!.settings.arguments as ScanModel;

    final CameraPosition puntoInicial = CameraPosition(
      target: scan.getLatLng(),
      zoom: 17,
      tilt: 50,
    );

    Set<Marker> markers = <Marker>{};
    markers.add(Marker(
      markerId: const MarkerId('geo-location'),
      position: scan.getLatLng(),
    ));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Mapa',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: BackButton(
          onPressed: () => Navigator.pop(context),
          color: Colors.white,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location, color: Colors.white),
            tooltip: 'Centrar en la ubicación',
            onPressed: () => _goToInitialPosition(puntoInicial),
          ),
          IconButton(
            icon: const Icon(Icons.layers, color: Colors.white),
            tooltip: 'Cambiar tipo de mapa',
            onPressed: () {
              setState(() {
                _currentMapType = _currentMapType == MapType.normal 
                    ? MapType.hybrid 
                    : MapType.normal;
              });
            },
          ),
        ],
      ),
      body: GoogleMap(
        mapType: _currentMapType,           // ← ahora sí funciona
        myLocationButtonEnabled: true,
        myLocationEnabled: true,            // ← recomendado añadir
        markers: markers,
        initialCameraPosition: puntoInicial,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      ),
    );
  }
}