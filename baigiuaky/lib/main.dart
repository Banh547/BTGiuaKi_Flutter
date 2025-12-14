import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/product_provider.dart';

// Mỗi bài là 1 màn hình riêng trong thư mục screens
import 'screens/ungdungdoimaunen_screen.dart' as udmn;
import 'screens/khachsan_screen.dart' as ks;
import 'screens/guide_screen.dart' as gd;
import 'screens/formdangnhap_screen.dart' as fdn;
import 'screens/formdangky_screen.dart' as fdk;
import 'screens/demso_screen.dart' as ds;
import 'screens/demgio_screen.dart' as dg;
import 'screens/classroom_screen.dart' as cr;
import 'screens/baitapapibuoi2_screen.dart' as bt2;
import 'screens/homepage_screen.dart' as hp1;
import 'screens/apibanhang_screen.dart' as apisale;

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ProductProvider())],
      child: const TongHopApp(),
    ),
  );
}

class TongHopApp extends StatelessWidget {
  const TongHopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "TongHop Flutter",
      theme: ThemeData(useMaterial3: true),
      home: const MenuScreen(),
    );
  }
}

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int selectedIndex = -1;

  late final List<_MenuItem> items = [
    _MenuItem(
      title: '1. Ứng dụng đổi màu nền',
      icon: Icons.palette_rounded,
      builder: () => const udmn.MyHomePage(),
    ),
    _MenuItem(
      title: '2. Khách sạn',
      icon: Icons.hotel_rounded,
      builder: () => const ks.MyHomePage(),
    ),
    _MenuItem(
      title: '3. Guide',
      icon: Icons.map_rounded,
      builder: () => const gd.MyHomePage(),
    ),
    _MenuItem(
      title: '4. Form đăng nhập',
      icon: Icons.login_rounded,
      builder: () => const fdn.HomeScreen(),
    ),
    _MenuItem(
      title: '5. Form đăng ký',
      icon: Icons.person_add_alt_1_rounded,
      builder: () => const fdk.MyHomePage(),
    ),
    _MenuItem(
      title: '6. Đếm số',
      icon: Icons.exposure_plus_1_rounded,
      builder: () => const ds.MyHomePage(),
    ),
    _MenuItem(
      title: '7. Đếm giờ',
      icon: Icons.timer_rounded,
      builder: () => const dg.MyHomePage(),
    ),
    _MenuItem(
      title: '8. Classroom',
      icon: Icons.school_rounded,
      builder: () => const cr.HomePage(),
    ),
    _MenuItem(
      title: '9. Bài tập API buổi 2',
      icon: Icons.api_rounded,
      builder: () => const bt2.ProductListScreen(),
    ),
    _MenuItem(
      title: '10. Homepage',
      icon: Icons.home_rounded,
      builder: () => const hp1.HomePage(),
    ),
    _MenuItem(
      title: '11. API Bán hàng',
      icon: Icons.shopping_cart_rounded,
      builder: () => const apisale.HomeScreen(),
    ),
  ];

  // ===== 🎨 PALETTE (theo ảnh bạn thích) =====
  static const pMaroon = Color(0xFF7F4A46);
  static const pMustard = Color(0xFFE7B35A);
  static const pTeal = Color(0xFF4B8F7F);
  static const pSand = Color(0xFFD6CDB4);
  static const pSlate = Color(0xFF5C6C78);

  static const sidebarBg = Color(0xFFF3EEE5);
  static const divider = pSand;

  @override
  Widget build(BuildContext context) {
    final selectedBg = pMustard.withOpacity(0.22);
    final hoverBg = pTeal.withOpacity(0.12);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 900;

        return Scaffold(
          // ===== HEADER =====
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: pSlate,
            foregroundColor: Colors.white,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            shape: const Border(bottom: BorderSide(color: divider, width: 1)),

            // ✅ Wide: icon book; Small: icon menu mở drawer
            leading: isWide
                ? const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: Icon(Icons.menu_book_rounded),
                  )
                : Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu_rounded),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                      tooltip: "Mở menu",
                    ),
                  ),

            title: const Text(
              'Danh mục bài Flutter',
              style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.2),
            ),

            // ✅ Small: thêm icon book ở bên phải cho đúng vibe
            actions: isWide
                ? null
                : const [
                    Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Icon(Icons.menu_book_rounded),
                    ),
                  ],
          ),

          // ===== Drawer cho màn nhỏ =====
          drawer: isWide
              ? null
              : Drawer(
                  backgroundColor: sidebarBg,
                  child: SafeArea(
                    child: _MenuList(
                      items: items,
                      selectedIndex: selectedIndex,
                      sidebarBg: sidebarBg,
                      divider: divider,
                      selectedBg: selectedBg,
                      hoverBg: hoverBg,
                      onSelect: (index) {
                        setState(() => selectedIndex = index);
                        Navigator.of(context).pop(); // ✅ đóng drawer
                      },
                    ),
                  ),
                ),

          // ===== Body =====
          body: isWide
              ? Row(
                  children: [
                    // CỘT TRÁI (menu)
                    SizedBox(
                      width: 330,
                      child: _MenuList(
                        items: items,
                        selectedIndex: selectedIndex,
                        sidebarBg: sidebarBg,
                        divider: divider,
                        selectedBg: selectedBg,
                        hoverBg: hoverBg,
                        onSelect: (index) =>
                            setState(() => selectedIndex = index),
                      ),
                    ),

                    // CỘT PHẢI (content)
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: selectedIndex == -1
                            ? const _EmptyRightPane(key: ValueKey('empty'))
                            : _RightPane(
                                key: ValueKey('page_$selectedIndex'),
                                child: items[selectedIndex].builder(),
                              ),
                      ),
                    ),
                  ],
                )
              : AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: selectedIndex == -1
                      ? const _EmptyRightPane(key: ValueKey('empty'))
                      : _RightPane(
                          key: ValueKey('page_$selectedIndex'),
                          child: items[selectedIndex].builder(),
                        ),
                ),
        );
      },
    );
  }
}

// ===== MENU LIST (dùng chung cho wide + drawer) =====
class _MenuList extends StatelessWidget {
  final List<_MenuItem> items;
  final int selectedIndex;

  final Color sidebarBg;
  final Color divider;
  final Color selectedBg;
  final Color hoverBg;

  final void Function(int index) onSelect;

  const _MenuList({
    required this.items,
    required this.selectedIndex,
    required this.sidebarBg,
    required this.divider,
    required this.selectedBg,
    required this.hoverBg,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: sidebarBg,
        border: Border(right: BorderSide(color: divider, width: 1)),
      ),
      child: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => Divider(height: 1, color: divider),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          final item = items[index];

          return InkWell(
            onTap: () => onSelect(index),
            child: Container(
              color: isSelected ? selectedBg : sidebarBg,
              child: Row(
                children: [
                  // ✅ Indicator bar mustard ở mép trái
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: isSelected ? 6 : 0,
                    height: 58,
                    color: _MenuScreenState.pMustard,
                  ),

                  Expanded(
                    child: ListTile(
                      dense: true,
                      hoverColor: hoverBg,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),

                      // ✅ Icon riêng từng mục
                      leading: Icon(
                        item.icon,
                        size: 22,
                        color: isSelected
                            ? _MenuScreenState.pMaroon
                            : _MenuScreenState.pSlate.withOpacity(0.75),
                      ),

                      title: Text(
                        item.title,
                        style: TextStyle(
                          color: isSelected
                              ? _MenuScreenState.pMaroon
                              : const Color(0xFF2B2B2B),
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),

                      // ✅ chấm chọn bên phải
                      trailing: Icon(
                        isSelected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        size: 18,
                        color: isSelected
                            ? _MenuScreenState.pMaroon
                            : _MenuScreenState.pSlate.withOpacity(0.55),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final IconData icon;
  final Widget Function() builder;

  _MenuItem({required this.title, required this.icon, required this.builder});
}

class _EmptyRightPane extends StatelessWidget {
  const _EmptyRightPane({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '👈 Chọn một mục ở bên trái để xem nội dung',
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}

class _RightPane extends StatelessWidget {
  final Widget child;
  const _RightPane({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.background,
      child: child,
    );
  }
}
