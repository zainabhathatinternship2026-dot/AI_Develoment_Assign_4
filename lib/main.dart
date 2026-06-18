import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // استيراد مكتبة النسخ للحافظة

void main() {
  runApp(const RecoveryApp());
}

class RecoveryApp extends StatelessWidget {
  const RecoveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mental Recovery',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal, // لون أساسي مريح ومناسب للتعافي النفسي
      ),
      home: const RecoveryPage(),
    );
  }
}

class RecoveryPage extends StatefulWidget {
  const RecoveryPage({super.key});

  @override
  State<RecoveryPage> createState() => _RecoveryPageState();
}

class _RecoveryPageState extends State<RecoveryPage> {
  final Random _random = Random();

  final List<String> _quotes = [
    "Healing is not linear, and that's okay.",
    "Every day is a new chance to begin again.",
    "Small steps forward are still progress.",
    "You have survived every difficult day so far.",
    "Rest is part of recovery, not a reward.",
    "Hope grows even in the quietest moments.",
    "Your strength is greater than your struggles.",
    "Be patient with yourself; growth takes time.",
    "One positive thought can change your whole day.",
    "You are worthy of peace, healing, and happiness."
  ];

  final List<Color> _pastelColors = [
    const Color(0xFFFDE2E4), // Soft Pink
    const Color(0xFFE2F0CB), // Light Green
    const Color(0xFFDDEAF6), // Baby Blue
    const Color(0xFFFFF1C1), // Soft Yellow
    const Color(0xFFE8DFF5), // Lavender
    const Color(0xFFD8F3DC), // Mint
    const Color(0xFFFFE5D9), // Peach
    const Color(0xFFE3F6F5), // Aqua
  ];

  late String _currentQuote;
  late Color _backgroundColor;

  // مصفوفة ديناميكية لحفظ العبارات المفضلة (الميزة الثانية)
  final List<String> _favoriteQuotes = [];

  @override
  void initState() {
    super.initState();
    _currentQuote = _quotes.first;
    _backgroundColor = _pastelColors.first;
  }

  void _generateHope() {
    setState(() {
      _currentQuote = _quotes[_random.nextInt(_quotes.length)];
      _backgroundColor = _pastelColors[_random.nextInt(_pastelColors.length)];
    });
  }

  // دالة نسخ النص إلى الحافظة (الميزة الأولى المضافة)
  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: _currentQuote));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied to clipboard! 📋'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // دالة إضافة/إزالة العبارة من المفضلة
  void _toggleFavorite() {
    setState(() {
      if (_favoriteQuotes.contains(_currentQuote)) {
        _favoriteQuotes.remove(_currentQuote);
      } else {
        _favoriteQuotes.add(_currentQuote);
      }
    });
  }

  // عرض قائمة المفضلة داخل Bottom Sheet حديث (الميزة الثالثة المضافة)
  void _showFavoritesBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.between,
                    children: [
                      const Text(
                        'My Favorite Doses 🤍',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      )
                    ],
                  ),
                  const SizedBox(height: 15),
                  _favoriteQuotes.isEmpty
                      ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 30),
                    child: Center(
                      child: Text(
                        'No favorites saved yet. Start adding some hope!',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ),
                  )
                      : Expanded(
                    child: ListView.builder(
                      itemCount: _favoriteQuotes.length,
                      itemBuilder: (context, index) {
                        final favQuote = _favoriteQuotes[index];
                        return Card(
                          elevation: 0,
                          color: Colors.grey.shade100,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(favQuote, style: const TextStyle(fontSize: 16)),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                              onPressed: () {
                                // حذف من المفضلة وتحديث القائمة داخل وخارج البوتوم شيت
                                setState(() {
                                  _favoriteQuotes.remove(favQuote);
                                });
                                setModalState(() {});
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      color: _backgroundColor,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            // زر الانتقال للمفضلة في الـ AppBar
            IconButton(
              icon: Badge(
                label: Text(_favoriteQuotes.length.toString()),
                isLabelVisible: _favoriteQuotes.isNotEmpty,
                child: const Icon(Icons.bookmark_border, size: 28, color: Colors.black87),
              ),
              onPressed: _showFavoritesBottomSheet,
            ),
            const SizedBox(width: 15),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.self_improvement,
                    size: 80,
                    color: Colors.black54,
                  ),
                  const SizedBox(height: 30),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Text(
                      _currentQuote,
                      key: ValueKey(_currentQuote),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // شريط الأدوات الصغير أسفل العبارة (النسخ والمفضلة)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.copy_rounded, color: Colors.black54),
                        tooltip: 'Copy Quote',
                        onPressed: _copyToClipboard,
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: Icon(
                          _favoriteQuotes.contains(_currentQuote)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: _favoriteQuotes.contains(_currentQuote)
                              ? Colors.redAccent
                              : Colors.black54,
                        ),
                        tooltip: 'Save to Favorites',
                        onPressed: _toggleFavorite,
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: _generateHope,
                    style: ElevatedButton.styleFrom(
                      elevation: 2,
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.teal.shade700,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Generate Hope',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}