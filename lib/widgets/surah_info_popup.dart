import 'package:quran/quran.dart' as quran;
import 'dart:async';
import 'package:flutter/material.dart';

List<int> getSurahsStartingAtPage(int pageNumber) {
  List<int> surahs = [];
  for (int surah = 1; surah <= 114; surah++) {
    int startPage = quran.getPageNumber(surah, 1);
    if (startPage == pageNumber) {
      surahs.add(surah);
    }
  }
  return surahs;
}

class SurahInfoAutoPopup extends StatefulWidget {
  final int pageNumber;
  const SurahInfoAutoPopup({super.key, required this.pageNumber});

  @override
  State<SurahInfoAutoPopup> createState() => _SurahInfoAutoPopupState();
}

class _SurahInfoAutoPopupState extends State<SurahInfoAutoPopup> {
  bool _show = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _checkAndShow();
  }

  @override
  void didUpdateWidget(covariant SurahInfoAutoPopup oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pageNumber != widget.pageNumber) {
      _checkAndShow();
    }
  }

  void _checkAndShow() {
    final surahs = getSurahsStartingAtPage(widget.pageNumber);
    if (surahs.isEmpty) return;

    setState(() => _show = true);

    _timer?.cancel();
    _timer = Timer(Duration(seconds: surahs.length == 1 ? 3 : 5), () {
      if (mounted) setState(() => _show = false);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final surahs = getSurahsStartingAtPage(widget.pageNumber);
    if (surahs.isEmpty || !_show) return const SizedBox.shrink();

    return AnimatedOpacity(
      opacity: _show ? 1 : 0,
      duration: const Duration(milliseconds: 300),
      child: Center(
        child: Container(
          margin: const EdgeInsets.only(bottom: 80),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.75),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: surahs.map((surahNum) {
              final name = quran.getSurahNameArabic(surahNum);
              final verses = quran.getVerseCount(surahNum);
              final isMakki = quran.getPlaceOfRevelation(surahNum) == "Makkah";

              if (surahs.length == 1) {
                return Text(
                  "سورة $name - ترتيبها: $surahNum - آياتها: $verses - ${isMakki ? "مكية" : "مدنية"}",
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                );
              } else {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    "$name - ترتيبها $surahNum - $verses آية - ${isMakki ? "مكية" : "مدنية"}",
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                );
              }
            }).toList(),
          ),
        ),
      ),
    );
  }
}