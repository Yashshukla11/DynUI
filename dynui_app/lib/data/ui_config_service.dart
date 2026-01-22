import 'dart:convert';
import 'dart:io';

import 'package:dynui_app/model/ui_component.dart';

const String baseUrl = 'http://10.0.2.2:3000';

Future<UIComponent> getUIComponents() async {
  try {
    final request = await HttpClient().getUrl(Uri.parse('$baseUrl/uiConfig'));

    final response = await request.close();

    if (response.statusCode != 200) {
      throw Exception('Failed to load UI config: ${response.statusCode}');
    }

    final body = await response.transform(utf8.decoder).join();

    final json = jsonDecode(body);

    return UIComponent.fromJson(json['components']);
  } catch (e) {
    throw Exception('Failed to fetch UI components: $e');
  }
}
