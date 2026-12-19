import 'package:flutter/material.dart';

void main() {
  runApp(const ThucHanh2App());
}

class ThucHanh2App extends StatelessWidget {
  const ThucHanh2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 2',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4A90E2)),
      ),
      home: const MainScaffoldPage(studentName: 'Nguyễn Ngọc Như Ý'),
    );
  }
}

class MainScaffoldPage extends StatefulWidget {
  final String studentName;

  const MainScaffoldPage({super.key, required this.studentName});

  @override
  State<MainScaffoldPage> createState() => _MainScaffoldPageState();
}

class _MainScaffoldPageState extends State<MainScaffoldPage> {
  int currentIndex = 0;
  int drawerSelectedIndex = 0;

  final List<String> drawerTitles = const [
    'Hộp thư',
    'Chính',
    'Mạng xã hội',
    'Khuyến mãi',
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const TravelTabPage(),
      const UserFormPage(),
      const CameraPlaceholderPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.studentName),
        backgroundColor: const Color(0xFFD6EAF8),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF4A90E2)),
              accountName: Text(widget.studentName),
              accountEmail: const Text('sinhvien@university.edu.vn'),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 36, color: Color(0xFF4A90E2)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.inbox),
              title: const Text('Hộp thư'),
              selected: drawerSelectedIndex == 0,
              onTap: () => _selectDrawerItem(0, 0),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Chính'),
              selected: drawerSelectedIndex == 1,
              onTap: () => _selectDrawerItem(1, 0),
            ),
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Mạng xã hội'),
              selected: drawerSelectedIndex == 2,
              onTap: () => _selectDrawerItem(2, 1),
            ),
            ListTile(
              leading: const Icon(Icons.local_offer),
              title: const Text('Khuyến mãi'),
              selected: drawerSelectedIndex == 3,
              onTap: () => _selectDrawerItem(3, 1),
            ),
          ],
        ),
      ),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tìm kiếm'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Chụp ảnh'),
        ],
      ),
    );
  }

  void _selectDrawerItem(int drawerIndex, int navIndex) {
    setState(() {
      drawerSelectedIndex = drawerIndex;
      currentIndex = navIndex;
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Đã chọn mục: ${drawerTitles[drawerIndex]}')),
    );
  }
}

class TravelTabPage extends StatelessWidget {
  const TravelTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            color: const Color(0xFFEBF5FB),
            child: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
                Tab(icon: Icon(Icons.train), text: 'Tàu hỏa'),
                Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [
                TravelShowcaseCard(
                  icon: Icons.directions_car,
                  label: 'Du lịch Xe hơi',
                  color: Color(0xFF2E86C1),
                ),
                TravelShowcaseCard(
                  icon: Icons.train,
                  label: 'Du lịch Tàu hỏa',
                  color: Color(0xFF1F618D),
                ),
                TravelShowcaseCard(
                  icon: Icons.directions_bike,
                  label: 'Du lịch Xe đạp',
                  color: Color(0xFF2874A6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TravelShowcaseCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const TravelShowcaseCard({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(24),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F9FD),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withValues(alpha: 0.35), width: 2),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.14),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 132, color: color),
            const SizedBox(height: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UserFormPage extends StatefulWidget {
  const UserFormPage({super.key});

  @override
  State<UserFormPage> createState() => _UserFormPageState();
}

class _UserFormPageState extends State<UserFormPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();

  String selectedGender = 'Nam';
  double selectedAge = 20;
  DateTime? selectedBirthDate;

  @override
  void dispose() {
    lastNameController.dispose();
    firstNameController.dispose();
    birthDateController.dispose();
    super.dispose();
  }

  String? _validateMinFourChars(String? value, String fieldLabel) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length <= 3) {
      return '$fieldLabel phải có nhiều hơn 3 ký tự';
    }
    return null;
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedBirthDate ?? DateTime(now.year - 20, now.month, now.day),
      firstDate: DateTime(1926),
      lastDate: now,
    );

    if (picked != null) {
      setState(() {
        selectedBirthDate = picked;
        birthDateController.text =
        '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  void _submitForm() {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final fullName =
        '${lastNameController.text.trim()} ${firstNameController.text.trim()}';
    final gender = selectedGender;
    final age = selectedAge.round();
    final birthDate = birthDateController.text.trim();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chúc mừng!'),
        content: Text(
          'Gửi biểu mẫu thành công.\n'
              'Họ và tên: $fullName\n'
              'Giới tính: $gender\n'
              'Độ tuổi: $age\n'
              'Ngày sinh: $birthDate',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _resetForm();
            },
            child: const Text('Đóng & Xóa form'),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    formKey.currentState?.reset();
    lastNameController.clear();
    firstNameController.clear();
    birthDateController.clear();
    setState(() {
      selectedGender = 'Nam';
      selectedAge = 20;
      selectedBirthDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Thông tin người dùng',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'Họ',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => _validateMinFourChars(v, 'Họ'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: firstNameController,
                    decoration: const InputDecoration(
                      labelText: 'Tên',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => _validateMinFourChars(v, 'Tên'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Giới tính', style: TextStyle(fontWeight: FontWeight.w600)),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Nam'),
                    value: 'Nam',
                    groupValue: selectedGender,
                    onChanged: (value) {
                      if (value != null) setState(() => selectedGender = value);
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Nữ'),
                    value: 'Nữ',
                    groupValue: selectedGender,
                    onChanged: (value) {
                      if (value != null) setState(() => selectedGender = value);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Độ tuổi: ${selectedAge.round()}'),
            Slider(
              min: 0,
              max: 100,
              divisions: 100,
              label: selectedAge.round().toString(),
              value: selectedAge,
              onChanged: (value) => setState(() => selectedAge = value),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: birthDateController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Ngày sinh',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: _pickBirthDate,
                ),
              ),
              onTap: _pickBirthDate,
              validator: (v) => _validateMinFourChars(v, 'Ngày sinh'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _submitForm,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('Gửi thông tin'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CameraPlaceholderPage extends StatelessWidget {
  const CameraPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.camera_alt, size: 96, color: Color(0xFF4A90E2)),
          SizedBox(height: 12),
          Text('Chế độ Chụp ảnh', style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}