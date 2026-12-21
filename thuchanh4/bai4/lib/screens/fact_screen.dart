import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class FactScreen extends StatefulWidget {
  final String? userEmail;

  const FactScreen({super.key, this.userEmail});

  @override
  State<FactScreen> createState() => _FactScreenState();
}

class _FactScreenState extends State<FactScreen> {
  late Future<String?> _factFuture;

  @override
  void initState() {
    super.initState();
    _factFuture = ApiService.getRandomFact();
  }

  void _refreshFact() {
    setState(() {
      _factFuture = ApiService.getRandomFact();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),
      appBar: AppBar(
        title: const Text('Cat Fact Explorer'),
        backgroundColor: const Color(0xFFBFD7EA),
        actions: [
          IconButton(
            tooltip: 'Đăng xuất / Đăng nhập',
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (widget.userEmail != null)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE5EC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Xin chào: ${widget.userEmail}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            Expanded(
              child: Center(
                child: FutureBuilder<String?>(
                  future: _factFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 12),
                          Text('Đang tải dữ liệu từ máy chủ...'),
                        ],
                      );
                    }

                    if (snapshot.hasError) {
                      return Card(
                        color: const Color(0xFFFFEBEE),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.wifi_off, color: Colors.red, size: 40),
                              const SizedBox(height: 10),
                              Text(
                                snapshot.error.toString().replaceFirst('Exception: ', ''),
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.red, fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    if (snapshot.hasData && (snapshot.data?.isNotEmpty ?? false)) {
                      return Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.pets, size: 36, color: Color(0xFF3A6EA5)),
                              const SizedBox(height: 14),
                              Text(
                                snapshot.data!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 18, height: 1.45),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return const Text('Không có dữ liệu hiển thị.');
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: _refreshFact,
                icon: const Icon(Icons.refresh),
                label: const Text('Làm mới (Refresh)'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
