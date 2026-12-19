import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';
import 'page3.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 2 - Trang trung gian'),
        backgroundColor: Colors.blue.shade100,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Consumer<ContainerDimensionController>(
                builder: (context, controller, child) {
                  return Text(
                    'Bán kính hiện tại từ Provider: ${controller.radius.toInt()} px',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  );
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  // Chuyển từ Page2 sang Page3 qua MaterialPageRoute
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Page3()),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Sang Page 3 (MaterialPageRoute)'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Quay lại Page 1'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
