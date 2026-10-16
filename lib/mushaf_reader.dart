import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'widgets/surah_info_popup.dart';

class MushafReader extends StatefulWidget {
  final int startPage;
  const MushafReader({super.key, this.startPage = 1});

  @override
  State<MushafReader> createState() => _MushafReaderState();
}

class _MushafReaderState extends State<MushafReader> {
  late PageController _controller;
  int currentPage = 1;
  Set<String> bookmarks = {};
  Map<String, List<dynamic>> ayahPositions = {};

  Future<void> loadAyahPositions() async {
    try {
      String data = await DefaultAssetBundle.of(context).loadString('assets/ayah_positions.json');
      setState(() {
        ayahPositions = Map<String, List<dynamic>>.from(
            jsonDecode(data).map((k,v)=> MapEntry(k.toString(), List<dynamic>.from(v)))
        );
      });
    } catch(e) {
      print('Error loading positions: $e');
    }
  }

  final List<Map<String, dynamic>> allSurahs = [
    {'name': 'الفاتحة', 'page': 1}, {'name': 'البقرة', 'page': 2},
    {'name': 'آل عمران', 'page': 50}, {'name': 'النساء', 'page': 77},
    {'name': 'المائدة', 'page': 106}, {'name': 'الأنعام', 'page': 128},
    {'name': 'الأعراف', 'page': 151}, {'name': 'الأنفال', 'page': 177},
    {'name': 'التوبة', 'page': 187}, {'name': 'يونس', 'page': 208},
    {'name': 'هود', 'page': 221}, {'name': 'يوسف', 'page': 235},
    {'name': 'الرعد', 'page': 249}, {'name': 'إبراهيم', 'page': 255},
    {'name': 'الحجر', 'page': 262}, {'name': 'النحل', 'page': 267},
    {'name': 'الإسراء', 'page': 282}, {'name': 'الكهف', 'page': 293},
    {'name': 'مريم', 'page': 305}, {'name': 'طه', 'page': 312},
    {'name': 'الأنبياء', 'page': 322}, {'name': 'الحج', 'page': 332},
    {'name': 'المؤمنون', 'page': 342}, {'name': 'النور', 'page': 350},
    {'name': 'الفرقان', 'page': 359}, {'name': 'الشعراء', 'page': 367},
    {'name': 'النمل', 'page': 377}, {'name': 'القصص', 'page': 385},
    {'name': 'العنكبوت', 'page': 396}, {'name': 'الروم', 'page': 404},
    {'name': 'لقمان', 'page': 411}, {'name': 'السجدة', 'page': 415},
    {'name': 'الأحزاب', 'page': 418}, {'name': 'سبأ', 'page': 428},
    {'name': 'فاطر', 'page': 434}, {'name': 'يس', 'page': 440},
    {'name': 'الصافات', 'page': 446}, {'name': 'ص', 'page': 453},
    {'name': 'الزمر', 'page': 458}, {'name': 'غافر', 'page': 467},
    {'name': 'فصلت', 'page': 477}, {'name': 'الشورى', 'page': 483},
    {'name': 'الزخرف', 'page': 489}, {'name': 'الدخان', 'page': 496},
    {'name': 'الجاثية', 'page': 499}, {'name': 'الأحقاف', 'page': 502},
    {'name': 'محمد', 'page': 507}, {'name': 'الفتح', 'page': 511},
    {'name': 'الحجرات', 'page': 515}, {'name': 'ق', 'page': 518},
    {'name': 'الذاريات', 'page': 520}, {'name': 'الطور', 'page': 523},
    {'name': 'النجم', 'page': 526}, {'name': 'القمر', 'page': 528},
    {'name': 'الرحمن', 'page': 531}, {'name': 'الواقعة', 'page': 534},
    {'name': 'الحديد', 'page': 537}, {'name': 'المجادلة', 'page': 542},
    {'name': 'الحشر', 'page': 545}, {'name': 'الممتحنة', 'page': 549},
    {'name': 'الصف', 'page': 551}, {'name': 'الجمعة', 'page': 553},
    {'name': 'المنافقون', 'page': 554}, {'name': 'التغابن', 'page': 556},
    {'name': 'الطلاق', 'page': 558}, {'name': 'التحريم', 'page': 560},
    {'name': 'الملك', 'page': 562}, {'name': 'القلم', 'page': 564},
    {'name': 'الحاقة', 'page': 566}, {'name': 'المعارج', 'page': 568},
    {'name': 'نوح', 'page': 570}, {'name': 'الجن', 'page': 572},
    {'name': 'المزمل', 'page': 574}, {'name': 'المدثر', 'page': 575},
    {'name': 'القيامة', 'page': 577}, {'name': 'الإنسان', 'page': 578},
    {'name': 'المرسلات', 'page': 580}, {'name': 'النبأ', 'page': 582},
    {'name': 'النازعات', 'page': 583}, {'name': 'عبس', 'page': 585},
    {'name': 'التكوير', 'page': 586}, {'name': 'الانفطار', 'page': 587},
    {'name': 'المطففين', 'page': 587}, {'name': 'الانشقاق', 'page': 589},
    {'name': 'البروج', 'page': 590}, {'name': 'الطارق', 'page': 591},
    {'name': 'الأعلى', 'page': 591}, {'name': 'الغاشية', 'page': 592},
    {'name': 'الفجر', 'page': 593}, {'name': 'البلد', 'page': 594},
    {'name': 'الشمس', 'page': 595}, {'name': 'الليل', 'page': 595},
    {'name': 'الضحى', 'page': 596}, {'name': 'الشرح', 'page': 596},
    {'name': 'التين', 'page': 597}, {'name': 'العلق', 'page': 597},
    {'name': 'القدر', 'page': 598}, {'name': 'البينة', 'page': 598},
    {'name': 'الزلزلة', 'page': 599}, {'name': 'العاديات', 'page': 599},
    {'name': 'القارعة', 'page': 600}, {'name': 'التكاثر', 'page': 600},
    {'name': 'العصر', 'page': 601}, {'name': 'الهمزة', 'page': 601},
    {'name': 'الفيل', 'page': 601}, {'name': 'قريش', 'page': 602},
    {'name': 'الماعون', 'page': 602}, {'name': 'الكوثر', 'page': 602},
    {'name': 'الكافرون', 'page': 603}, {'name': 'النصر', 'page': 603},
    {'name': 'المسد', 'page': 603}, {'name': 'الإخلاص', 'page': 604},
    {'name': 'الفلق', 'page': 604}, {'name': 'الناس', 'page': 604},
  ];

  Map<int, List<String>> pageOverride = {
    582: ['النبأ'], 583: ['النازعات'], 584: ['النازعات'], 585: ['عبس'],
    586: ['التكوير'], 587: ['الانفطار', 'المطففين'], 588: ['المطففين'],
    589: ['الانشقاق'], 590: ['البروج'], 591: ['الطارق', 'الأعلى'],
    592: ['الغاشية'], 593: ['الفجر'], 594: ['البلد'],
    595: ['الشمس', 'الليل'], 596: ['الضحى', 'الشرح'],
    597: ['التين', 'العلق'], 598: ['القدر', 'البينة'],
    599: ['الزلزلة', 'العاديات'], 600: ['القارعة', 'التكاثر'],
    601: ['العصر', 'الهمزة', 'الفيل'],
    602: ['قريش', 'الماعون', 'الكوثر'],
    603: ['الكافرون', 'النصر', 'المسد'],
    604: ['الإخلاص', 'الفلق', 'الناس'],
  };

  @override
  void initState() {
    super.initState();
    currentPage = widget.startPage;
    _controller = PageController(initialPage: widget.startPage - 1);
    loadAyahPositions();
    SharedPreferences.getInstance().then((prefs) {
      setState(() {
        bookmarks = (prefs.getStringList('bookmarks')?? []).toSet();
      });
    });
  }

  String getSurahName(int page) {
    if (pageOverride.containsKey(page)) return pageOverride[page]!.join(' - ');
    var same = allSurahs.where((s) => s['page'] == page).map((s) => s['name']).toList();
    if (same.isNotEmpty) return same.join(' - ');
    String last = 'الفاتحة';
    for (var s in allSurahs) {
      if (page >= (s['page'] as int)) last = s['name'] as String; else break;
    }
    return last;
  }

  String getJuz(int page) {
    if (page >= 582) return 'الجزء 30'; if (page >= 562) return 'الجزء 29';
    if (page >= 542) return 'الجزء 28'; if (page >= 522) return 'الجزء 27';
    if (page >= 502) return 'الجزء 26'; if (page >= 482) return 'الجزء 25';
    if (page >= 462) return 'الجزء 24'; if (page >= 442) return 'الجزء 23';
    if (page >= 422) return 'الجزء 22'; if (page >= 402) return 'الجزء 21';
    if (page >= 382) return 'الجزء 20'; if (page >= 362) return 'الجزء 19';
    if (page >= 342) return 'الجزء 18'; if (page >= 322) return 'الجزء 17';
    if (page >= 302) return 'الجزء 16'; if (page >= 282) return 'الجزء 15';
    if (page >= 262) return 'الجزء 14'; if (page >= 242) return 'الجزء 13';
    if (page >= 222) return 'الجزء 12'; if (page >= 201) return 'الجزء 11';
    if (page >= 182) return 'الجزء 10'; if (page >= 162) return 'الجزء 9';
    if (page >= 142) return 'الجزء 8'; if (page >= 121) return 'الجزء 7';
    if (page >= 102) return 'الجزء 6'; if (page >= 82) return 'الجزء 5';
    if (page >= 62) return 'الجزء 4'; if (page >= 42) return 'الجزء 3';
    if (page >= 22) return 'الجزء 2'; return 'الجزء 1';
  }

  void showAyahOptionsSheetDirect(BuildContext context, int pageNumber, int ayahNumber) {
    String surahName = getSurahName(pageNumber);
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('الآية $ayahNumber - $surahName', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.menu_book, color: Color(0xFFD4AF37)),
                title: const Text('التفسير', style: TextStyle(color: Colors.white)),
                onTap: () { Navigator.pop(context); },
              ),
              ListTile(
                leading: const Icon(Icons.headphones, color: Color(0xFFD4AF37)),
                title: const Text('الاستماع للآية', style: TextStyle(color: Colors.white)),
                onTap: () { Navigator.pop(context); },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> toggleBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (bookmarks.contains(currentPage.toString())) {
        bookmarks.remove(currentPage.toString());
      } else {
        bookmarks.clear();
        bookmarks.add(currentPage.toString());
      }
    });
    await prefs.setStringList('bookmarks', bookmarks.toList());
    await prefs.setInt('lastPage', currentPage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF3DB),
      body: Column(
        children: [
          Container(
            height: 90,
            padding: const EdgeInsets.only(top: 30, left: 16, right: 16, bottom: 5),
            color: Colors.white,
            child: Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(getJuz(currentPage), style: const TextStyle(fontSize: 14)),
                Expanded(child: Center(child: Text(getSurahName(currentPage), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold), textAlign: TextAlign.center))),
                IconButton(
                  icon: Icon(bookmarks.contains(currentPage.toString())? Icons.bookmark : Icons.bookmark_border, color: bookmarks.contains(currentPage.toString())? Colors.blue : Colors.black54),
                  onPressed: toggleBookmark,
                ),
              ],
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              reverse: true,
              itemCount: 604,
              onPageChanged: (i) async {
                setState(() => currentPage = i + 1);
                final prefs = await SharedPreferences.getInstance();
                await prefs.setInt('lastPage', i + 1);
              },
              itemBuilder: (_, index) {
                int pageNum = index + 1;
                List<dynamic> positions = ayahPositions[pageNum.toString()] ?? [];
                return Stack(
                  children: [
                    Image.asset('assets/madinah_mushaf/page$pageNum.png',
                      fit: BoxFit.contain,
                    ),
                    SurahInfoAutoPopup(pageNumber: pageNum),

                    // --- هذا هو الجزء الصح 100% للضغط ---
                    ...positions.map((pos) {
                      return Positioned(
                        left: (pos['x'] as num).toDouble(),
                        top: (pos['y'] as num).toDouble(),
                        child: GestureDetector(
                          onTap: () {
                            int ayahNum = (pos['ayah'] as num).toInt();
                            print('CLICKED AYAH $ayahNum');
                            showAyahOptionsSheetDirect(context, pageNum, ayahNum);
                          },
                          child: Container(
                            width: (pos['width'] as num?)?.toDouble() ?? 50,
                            height: (pos['height'] as num?)?.toDouble() ?? 35,
                            color: Colors.red.withOpacity(0.35), // خليها 0.01 بعد ما تتأكد انها شغالة
                            child: Center(child: Text('${pos['ayah']}', style: const TextStyle(color: Colors.white, fontSize: 9))),
                          ),
                        ),
                      );
                    }).toList(),

                    Container(height: 35, color: Colors.white, child: Center(child: Text('$currentPage'))),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}