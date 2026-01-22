import 'package:dynui_app/data/ui_config_service.dart';
import 'package:dynui_app/model/ui_component.dart';
import 'package:dynui_app/render/component_render.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Server Driven UI'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: FutureBuilder<UIComponent>(
          future: getUIComponents(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }

            if (snapshot.hasError) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 48),
                  const SizedBox(height: 16),
                  Text('Error: ${snapshot.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Trigger rebuild to retry
                      (context as Element).markNeedsBuild();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              );
            }

            if (!snapshot.hasData) {
              return const Text('No data available');
            }

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: renderComponent(snapshot.data!),
            );
          },
        ),
      ),
    );
  }
}
