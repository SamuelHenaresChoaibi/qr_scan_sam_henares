import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/providers/scan_list_provider.dart';
import 'package:qr_scan/utils/utils.dart';

class ScanTiles extends StatelessWidget {
  final String tipo;

  const ScanTiles({Key? key, required this.tipo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scanListProvider = Provider.of<ScanListProvider>(context);
    final scans = scanListProvider.scans;

    final filteredScans = scans.where((s) => s.tipo == tipo).toList();

    return ListView.builder(
      itemCount: filteredScans.length,
      itemBuilder: (_, index) => Dismissible(
        key: UniqueKey(),
        background: Container(
          color: Colors.red,
          child: const Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 20.0),
              child: Icon(Icons.delete, color: Colors.white),
            ),
          ),
        ),
        onDismissed: (DismissDirection direction) {
          scanListProvider.deleteScanById(filteredScans[index].id!);
        },
        child: ListTile(
          title: Text(filteredScans[index].valor),
          leading: Icon(tipo == 'http' ? Icons.home_outlined : Icons.map_outlined),
          subtitle: Text(filteredScans[index].id.toString()),
          trailing: const Icon(Icons.keyboard_arrow_right, color: Colors.grey),
          onTap: () {
            launchURL(context, filteredScans[index]);
          },
    
        ),
      ),
    );
  }
}