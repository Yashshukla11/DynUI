import 'package:dynui_app/model/ui_component.dart';
import 'package:flutter/material.dart';

Widget renderComponent(UIComponent component) {

  switch (component.type) {
    case 'text':
    return Text(component.value ?? '',style:const TextStyle(fontSize: 16), textAlign: TextAlign.center);

    case 'image':
    return Image.network(component.url ?? '');

    default:
    return const Text('Unknown component');
  }
}