import 'package:http/http.dart' as http;
// jsonDecode - turns JSON strin into Dart List or Map.
import 'dart:convert';

// 'async' says that inside this function are some tasks which does not execute instantly.
void main() async {
  // Important: Uri.parse turns a string into reference object.
  final url = Uri.parse('http://localhost/shop-api/api.php?tabelle=produkte');

  print('Send a query to the server...'); // fetching data.
  try {
    // Make GET-request to our address.
    // key word'await' forces program to wait until server responds.
    final response = await http.get(url);

    // Check response status.
    if (response.statusCode == 200) {
      print('Response status OK!');
      print('PRODUCTS IN OUR SHOP:');

      final List<dynamic> products = jsonDecode(response.body);

      for (var product in products) {
        // We retrieve the values ​​from DB using the keys provided by PHP.
        String id = product['produktnummer'] ?? 'No ID';
        String name = product['produktbezeichnung'] ?? 'Unknown Product';
        String price = product['einzelpreis'] ?? '0.00';
        int herstellerId = product['hersteller_id'] ?? 'No Brand';

        print(
          'ID: $id | Product: $name | Price: $price € | Brand ID: $herstellerId',
        );
      }

      // response.body — actual response body (JSON) returned by PHP.
      // print(response.body);
    } else {
      // If server responsed 400, 404 or 500
      print('Server returned error. Status-code: ${response.statusCode}');
    }
  } catch (error) {
    // if XAMPP is not running, or address is wrong, this block will execute.
    print('Could not connect the server, check XAMPP!');
    print('Error: $error');
  }
}
