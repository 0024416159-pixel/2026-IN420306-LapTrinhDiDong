import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final TextEditingController _radiusController = TextEditingController();
  String? _errorMessage;

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  void _handleUpdateRadius(BuildContext context) {
    final text = _radiusController.text.trim();
    if (text.isEmpty) {
      setState(() {
        _errorMessage = 'Vui lòng nhập bán kính (từ 10 đến 200 pixel)';
      });
      return;
    }

    final double? newRadius = double.tryParse(text);
    if (newRadius == null || newRadius < 10 || newRadius > 200) {
      setState(() {
        _errorMessage = 'Giá trị không hợp lệ! Vui lòng nhập từ 10 đến 200 pixel.';
      });
      return;
    }

    setState(() {
      _errorMessage = null;
    });

    // Cập nhật trạng thái qua Provider
    context.read<ContainerDimensionController>().updateRadius(newRadius);
    FocusScope.of(context).unfocus(); // Ẩn bàn phím sau khi cập nhật
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 1 - Trang chủ & Provider'),
        backgroundColor: Colors.blue.shade100,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hiển thị Container hình tròn lắng nghe thay đổi bằng Consumer
            Center(
              child: Consumer<ContainerDimensionController>(
                builder: (context, controller, child) {
                  return Container(
                    width: controller.radius * 2,
                    height: controller.radius * 2,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade300,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.blue.shade800, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'r = ${controller.radius.toInt()}',
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // Ô nhập bán kính chỉ nhận số 0-9
            TextField(
              controller: _radiusController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly, // Chỉ cho phép nhập 0-9
              ],
              decoration: InputDecoration(
                labelText: 'Nhập bán kính mới (10 - 200 px)',
                border: const OutlineInputBorder(),
                errorText: _errorMessage, // Tự động hiện chữ đỏ cảnh báo lỗi bên dưới
              ),
            ),
            const SizedBox(height: 12),

            // Nút Cập nhật
            ElevatedButton(
              onPressed: () => _handleUpdateRadius(context),
              child: const Text('Cập nhật'),
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),

            // Chuyển từ Page1 sang Page2 qua pushNamed('/second')
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/second');
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Sang Page 2 (pushNamed)'),
            ),
          ],
        ),
      ),
    );
  }
}
