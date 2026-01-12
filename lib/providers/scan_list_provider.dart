import 'package:flutter/foundation.dart';
import 'package:qr_scan/models/scan_model.dart';
import 'package:qr_scan/providers/db_provider.dart';

class ScanListProvider extends ChangeNotifier {
  List<ScanModel> scans = [];
  String tipoSeleccionado = 'http';

Future<ScanModel> nuevoScan(String valor) async {
  final nuevoScan = ScanModel(valor: valor);
  final id = await DBProvider.db.insertScan(nuevoScan);
  nuevoScan.id = id;

  scans.add(nuevoScan);
  notifyListeners();     

  return nuevoScan;
}
  
  cargarScans() async {
    final scansDB = await DBProvider.db.getAllScans();
    scans = [...scansDB];
    notifyListeners();
  }

  cargarScansPorTipo(String tipo) async {
    final scansDB = await DBProvider.db.getAllScans();
    scans = scansDB.where((scan) => scan.tipo == tipo).toList();
    tipoSeleccionado = tipo;
    notifyListeners();
  }


  deleteAllScans() async {
    await DBProvider.db.deleteAllScans();
    scans = [];
    notifyListeners();
  }

  deleteScanById(int id) async {
    await DBProvider.db.deleteScan(id);
    cargarScansPorTipo(tipoSeleccionado);
  }
}