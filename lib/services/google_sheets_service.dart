import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:googleapis/sheets/v4.dart' as sheets;
import 'package:googleapis_auth/auth_io.dart';
// import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:stacked/stacked_annotations.dart';

class GoogleSheetsService {
  final String? spreadsheetId;
  final Future<sheets.SheetsApi> sheetsApi;

  GoogleSheetsService({@factoryParam required this.spreadsheetId})
    : sheetsApi = _createSheetsApi(dotenv.get('SHEET_CRED'));

  static Future<sheets.SheetsApi> _createSheetsApi(String credentialsJson) {
    final credentials = jsonDecode(credentialsJson);
    final accountCredentials = ServiceAccountCredentials.fromJson(credentials);
    // final scopes = [sheets.SheetsApi.spreadsheetsReadonlyScope];
    final scopes = [
      sheets.SheetsApi.spreadsheetsScope,
      'https://www.googleapis.com/auth/drive',
      'https://www.googleapis.com/auth/drive.file',
      'https://www.googleapis.com/auth/drive.resource',
    ];
    // final client = http.Client();

    return clientViaServiceAccount(accountCredentials, scopes).then((
      authClient,
    ) {
      return sheets.SheetsApi(authClient);
    });
  }

  Future<List<List<Object?>>> fetchData(String range) async {
    final sheetsAp = await sheetsApi;
    final response = await sheetsAp.spreadsheets.values.get(
      spreadsheetId!,
      range,
    );
    return response.values ?? [];
  }

  Future<void> appendData(String range, List<List<Object>> values) async {
    final sheetsAp = await sheetsApi;
    final request = sheets.ValueRange.fromJson({'values': values});
    try {
      await sheetsAp.spreadsheets.values.append(
        request,
        spreadsheetId!,
        range,
        valueInputOption: 'RAW',
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> appendDataWithFormula(
    String range,
    List<List<Object>> values,
  ) async {
    final sheetsAp = await sheetsApi;
    // Fetch the current values in the sheet to find the last row
    final response = await sheetsAp.spreadsheets.values.get(
      spreadsheetId!,
      range,
    );
    // print(response.values!);
    // print(response);
    final x = response.values!.length + 1;
    // print(x);

    final formula = [
      "=SUMIF(credit!B:B, B$x, credit!D:D)",
      "=SUMIF(credit!B:B, B$x, credit!E:E)",
      "=COUNTIF(credit!B:B, B$x)",
    ];

    values.first.addAll(formula);

    final request = sheets.ValueRange.fromJson({'values': values});
    try {
      await sheetsAp.spreadsheets.values.append(
        request,
        spreadsheetId!,
        range,
        valueInputOption: 'USER_ENTERED',
      );
      values.first.remove("=SUMIF(credit!B:B, B$x, credit!D:D)");
      values.first.remove("=SUMIF(credit!B:B, B$x, credit!E:E)");
      values.first.remove('=COUNTIF(credit!B:B, B$x)');
    } catch (e) {
      rethrow;
    }
  }

  Future<void> appendAbrahamShops(
    String range,
    List<List<Object>> values,
  ) async {
    final sheetsAp = await sheetsApi;
    // Fetch the current values in the sheet to find the last row
    final response = await sheetsAp.spreadsheets.values.get(
      spreadsheetId!,
      range,
    );
    // print(response.values!);
    // print(response);
    final x = response.values!.length + 1;
    // print(x);

    final formula = ["=SUMIF(credit!B:B, B$x, credit!D:D)", "=0.05*E$x"];

    values.first.addAll(formula);

    final request = sheets.ValueRange.fromJson({'values': values});
    try {
      await sheetsAp.spreadsheets.values.append(
        request,
        spreadsheetId!,
        range,
        valueInputOption: 'USER_ENTERED',
      );
      values.first.remove('=SUMIF(credit!B:B, B$x, credit!D:D)');
      values.first.remove('=0.05*E$x');
    } catch (e) {
      rethrow;
    }
  }

  Future<void> appendotherDataWithFormula(
    String range,
    List<List<Object>> values,
  ) async {
    final sheetsAp = await sheetsApi;
    // Fetch the current values in the sheet to find the last row
    final response = await sheetsAp.spreadsheets.values.get(
      spreadsheetId!,
      range,
    );
    if (response.values == null) return;
    final x = response.values!.length + 1;
    final formula = [
      "=SUMIF(credit!B:B, B$x, credit!D:D)",
      "=SUMIF(credit!B:B, B$x, credit!E:E)",
      "=COUNTIF(credit!B:B, B$x)",
    ];

    values.first.addAll(formula);

    final request = sheets.ValueRange.fromJson({'values': values});
    try {
      await sheetsAp.spreadsheets.values.append(
        request,
        spreadsheetId!,
        range,
        valueInputOption: 'USER_ENTERED',
      );
    } catch (e) {
      rethrow;
    }
  }
}

// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:gsheets/gsheets.dart';

// class GoogleSheetsService {
//   final _gsheets = GSheets(dotenv.get('SHEET_CRED'));

//   Spreadsheet? _spreadsheet;
//   Worksheet? _productSheet;

//   Future<void> init() async {
//     _spreadsheet ??= await _gsheets.spreadsheet(dotenv.get('SHEET_CRED'));
//     _productSheet ??= _spreadsheet!.worksheetByTitle('products');
//   }

//   void updateRow() async {
//    if (_productSheet != null) {
//     //  await _productSheet!.values.insertRow(row, values)
//   await _productSheet!.values.insertRow(
//     2,
//     [200, 'Ex Product A', 60, 110.0],
//   );
//    }

//   }
// }
