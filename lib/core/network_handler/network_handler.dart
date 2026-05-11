import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:io';

Future<bool> isNetworkAvailable() async {
  //Checking for the connectivity
  List<ConnectivityResult> connection = await Connectivity()
      .checkConnectivity();
  //If connected to mobile data or wifi
  if (connection.contains(ConnectivityResult.mobile) ||
      connection.contains(ConnectivityResult.wifi) ||
      connection.contains(ConnectivityResult.ethernet)) {
    //Returning result as true
    return true;
  } else {
    //Returning result as false
    return false;
  }
}

Future<bool> hasRealInternet({String? hostName}) async {
  final isConnected = await isNetworkAvailable();
  if (!isConnected) return false;

  try {
    final result = await InternetAddress.lookup(
      hostName ?? 'kite.zerodha.com',
    ).timeout(const Duration(seconds: 15));

    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      final response = await HttpClient()
          .getUrl(Uri.parse("https://www.gstatic.com/generate_204"))
          .then((req) => req.close())
          .timeout(const Duration(seconds: 15));

      return response.statusCode == 204;
    }
  } catch (e) {
    log("hasRealInternet check failed: $e");
  }

  return false;
}
