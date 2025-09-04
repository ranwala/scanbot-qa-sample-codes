// Declare the asset in your pubspec.yaml
flutter:
  assets:
    - assets/de_address_database.bin

// Access the file in your code using Flutter’s asset API
import 'package:flutter/services.dart' show rootBundle;
import 'dart:io';
import 'package:path_provider/path_provider.dart';

Future<String> getAddressDatabasePath() async {
  final byteData = await rootBundle.load('assets/de_address_database.bin');
  final file = File('${(await getTemporaryDirectory()).path}/de_address_database.bin');
  await file.writeAsBytes(byteData.buffer.asUint8List());
  return file.path;
}

// Usage example
var path = await getAddressDatabasePath(); // Get the path to the binary file

var address = DeAddressParserConfiguration(documentTypes: [DeResidencePermitFront.DOCUMENT_TYPE,
  DeResidencePermitBack.DOCUMENT_TYPE], 
  binaryFileAddressDatabase: path); // Pass the path to the configuration

