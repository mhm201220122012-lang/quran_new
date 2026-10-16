import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qcf_quran_plus/qcf_quran_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quran/quran.dart' as quran;
import 'mushaf_reader.dart';
final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(IslamicApp());
}

const List<String> surahNames = ["الفاتحة","البقرة","آل عمران","النساء","المائدة","الأنعام","الأعراف","الأنفال","التوبة","يونس","هود","يوسف","الرعد","إبراهيم","الحجر","النحل","الإسراء","الكهف","مريم","طه","الأنبياء","الحج","المؤمنون","النور","الفرقان","الشعراء","النمل","القصص","العنكبوت","الروم","لقمان","السجدة","الأحزاب","سبأ","فاطر","يس","الصافات","ص","الزمر","غافر","فصلت","الشورى","الزخرف","الدخان","الجاثية","الأحقاف","محمد","الفتح","الحجرات","ق","الذاريات","الطور","النجم","القمر","الرحمن","الواقعة","الحديد","المجادلة","الحشر","الممتحنة","الصف","الجمعة","المنافقون","التغابن","الطلاق","التحريم","الملك","القلم","الحاقة","المعارج","نوح","الجن","المزمل","المدثر","القيامة","الإنسان","المرسلات","النبأ","النازعات","عبس","التكوير","الانفطار","المطففين","الانشقاق","البروج","الطارق","الأعلى","الغاشية","الفجر","البلد","الشمس","الليل","الضحى","الشرح","التين","العلق","القدر","البينة","الزلزلة","العاديات","القارعة","التكاثر","العصر","الهمزة","الفيل","قريش","الماعون","الكوثر","الكافرون","النصر","المسد","الإخلاص","الفلق","الناس"];

const List<int> surahStartPages = [1,2,50,77,106,128,151,177,187,208,221,235,249,255,262,267,282,293,305,312,322,332,342,350,359,367,377,385,396,404,411,415,418,428,434,440,446,453,458,467,477,483,489,496,499,502,507,511,515,518,520,523,526,528,531,534,537,542,545,549,551,553,554,556,558,560,562,564,566,568,570,572,574,575,577,578,580,582,583,585,586,587,587,589,590,591,591,592,593,594,595,595,596,596,597,597,598,598,599,599,600,600,601,601,601,602,602,602,603,603,603,604,604,604];
const List<int> juzStartPages = [1,22,42,62,82,102,121,142,162,182,201,222,242,262,282,302,322,342,362,382,402,422,442,462,482,502,522,542,562,582];
class IslamicApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorObservers: [routeObserver],
      theme: ThemeData(fontFamily: 'Cairo'),
      home: EhdahPage(),
    );
  }
}

// 1. صفحة الإهداء
// 1. صفحة الإهداء - تم إصلاح الـ Overflow
class EhdahPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F2C2A),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 60),
              Icon(Icons.auto_stories, size: 90, color: Color(0xFFD4AF37)),
              SizedBox(height: 30),
              Text("القرآن الكريم مع الأذكار",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 25),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                    border: Border.all(color: Color(0xFFD4AF37)),
                    borderRadius: BorderRadius.circular(15)),
                child: Text(
                  "صدقة جارية عن روح والدي المرحوم بإذن الله\nيوسف سالم أبو غليون\n\nاللهم اغفر له وارحمه واجعل قبره روضة من رياض الجنة واجعل هذا العمل في ميزان حسناته",
                  style: TextStyle(
                      color: Colors.white, fontSize: 18, height: 1.8),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 50),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFD4AF37),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text("التالي"),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}


// 2. الصفحة الرئيسية 4 كبسات
class HomePage extends StatelessWidget {
  final items = [
    {"title": "القرآن الكريم", "icon": Icons.menu_book_rounded},
    {"title": "أذكار الصباح", "icon": Icons.wb_sunny_rounded},
    {"title": "أذكار المساء", "icon": Icons.nights_stay_rounded},
    {"title": "المسبحة", "icon": Icons.fingerprint},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F3E8),
      appBar: AppBar(title: Text("صدقة عن روح يوسف أبو غليون"),
          backgroundColor: Color(0xFF0F2C2A),
          centerTitle: true),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16),
        itemCount: 4,
        itemBuilder: (context, i) {
          return InkWell(
            onTap: () {
              if (i == 0) Navigator.push(
                  context, MaterialPageRoute(builder: (_) => QuranListPage()));
              if (i == 1) Navigator.push(context, MaterialPageRoute(
                  builder: (_) =>
                      AzkarPage(title: "أذكار الصباح", azkar: sabahAzkar)));
              if (i == 2) Navigator.push(context, MaterialPageRoute(
                  builder: (_) =>
                      AzkarPage(title: "أذكار المساء", azkar: masaaAzkar)));
              if (i == 3) Navigator.push(context,
                  MaterialPageRoute(builder: (_) => TasbeehChoicePage()));
            },
            child: Container(
              decoration: BoxDecoration(color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)]),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(items[i]['icon'] as IconData, size: 50,
                    color: Color(0xFF0F2C2A)),
                SizedBox(height: 12),
                Text(items[i]['title'] as String, style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
              ]),
            ),
          );
        },
      ),
    );
  }
}

// 3. قائمة السور - مصحف مصور أوفلاين
// 3. قائمة السور - نسخة ملونة وجميلة مع بحث وأجزاء وحفظ
// تم إصلاح هذه الصفحة بالكامل - كانت متكررة جوا بعض
class QuranViewPage extends StatefulWidget {
  final int initialPage;
  final Function(int) onPageSave;
  const QuranViewPage({super.key, required this.initialPage, required this.onPageSave});
  @override
  State<QuranViewPage> createState() => _QuranViewPageState();
}

class _QuranViewPageState extends State<QuranViewPage> {
  late PageController _controller;
  int _currentPage = 1;
  String _currentSurah = "الفاتحة";
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: widget.initialPage - 1);
    _currentPage = widget.initialPage;
    _currentSurah = getSurahName(widget.initialPage);

    Future.delayed(Duration(milliseconds: 50), () {
      if (mounted) {
        setState(() => _isReady = true);
      }
    });
  }

  String getSurahName(int page) {
    List<String> namesOnSamePage = [];
    for (int i = 0; i < surahStartPages.length; i++) {
      if (surahStartPages[i] == page) {
        namesOnSamePage.add(surahNames[i]);
      }
    }
    if (namesOnSamePage.isNotEmpty) {
      return namesOnSamePage.join(" و");
    } else {
      for (int i = surahStartPages.length - 1; i >= 0; i--) {
        if (page >= surahStartPages[i]) {
          return surahNames[i];
        }
      }
      return surahNames[0];
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isReady) {
      return Scaffold(
        backgroundColor: const Color(0xFFF7F3E8),
        body: Center(child: CircularProgressIndicator(color: Color(0xFF0F2C2A))),
      );
    }
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F2C2A),
        foregroundColor: Colors.white,
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text("$_currentSurah - صفحة $_currentPage", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: EdgeInsets.only(left: 12, right: 4),
            decoration: BoxDecoration(
              color: Color(0xFF1A4D4A),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(Icons.bookmark, color: Color(0xFFD4AF37)),
              tooltip: "حفظ الصفحة",
              onPressed: () {
                int currentPage = (_controller.hasClients? (_controller.page?.toInt()?? 0) + 1 : 1);
                widget.onPageSave(currentPage);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("تم حفظ الصفحة $currentPage")),
                );
              },
            ),
          ),
          SizedBox(width: 8),
        ],
      ),
      body: RepaintBoundary(
        child: QuranPageView(
          pageController: _controller,
          highlights: const [],
          isDarkMode: false,
          onPageChanged: (page) {
            int realPage = page + 1;
            widget.onPageSave(realPage);
            setState(() {
              _currentPage = realPage;
              _currentSurah = getSurahName(realPage);
            });
          },
        ),
      ),
    );
  }
}
class QuranListPage extends StatefulWidget {
  const QuranListPage({super.key});
  @override
  State<QuranListPage> createState() => _QuranListPageState();
}

class _QuranListPageState extends State<QuranListPage> {
  int savedPage = 1;
  @override
  void initState() { super.initState(); _loadSavedPage(); }
  _loadSavedPage() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() { savedPage = prefs.getInt('lastPage')?? 1; });
  }
  _savePage(int page) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('lastPage', page);
    setState(() { savedPage = page; });
  }
  void _goToPage(int page) {
    if (page < 1 || page > 604) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => MushafReader(startPage: page)));
  }

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {"title": "الفهرس", "icon": Icons.menu_book, "page": SurahIndexPage(onTap: _goToPage)},
      {"title": "علامة الحفظ", "icon": Icons.bookmark, "page": BookmarkPage(savedPage: savedPage, onGo: _goToPage)},
      {"title": "الأجزاء", "icon": Icons.auto_stories, "page": JuzPage(onTap: _goToPage)},
      {"title": "أرقام الصفحات", "icon": Icons.grid_view, "page": PagesGridPage(onTap: _goToPage)},
      {"title": "البحث", "icon": Icons.search, "page": SearchPage(onTap: _goToPage)},
      {"title": "دعاء الختم", "icon": Icons.favorite, "page": DuaKhatmPage()},
      {"title": "الإهداء", "icon": Icons.volunteer_activism, "page": EhdahFinalPage()},
    ];
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E8),
      appBar: AppBar(backgroundColor: const Color(0xFF0F2C2A), title: const Text("القرآن الكريم", style: TextStyle(color: Colors.white)), iconTheme: const IconThemeData(color: Colors.white)),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: menuItems.length,
        itemBuilder: (c, i) => Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            leading: CircleAvatar(backgroundColor: const Color(0xFF0F2C2A), radius: 28, child: Icon(menuItems[i]["icon"] as IconData, color: const Color(0xFFD4AF37))),
            title: Text(menuItems[i]["title"] as String, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Color(0xFF0F2C2A))),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black38),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => menuItems[i]["page"] as Widget)),
          ),
        ),
      ),
    );
  }
}

class SurahIndexPage extends StatefulWidget { final Function(int) onTap; const SurahIndexPage({super.key, required this.onTap}); @override State<SurahIndexPage> createState() => _SurahIndexPageState(); }
class _SurahIndexPageState extends State<SurahIndexPage> { String q = ""; @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: const Text("الفهرس"), backgroundColor: Color(0xFF0F2C2A), foregroundColor: Colors.white), body: Column(children: [Padding(padding: EdgeInsets.all(8), child: TextField(onChanged: (v) => setState(() => q = v), decoration: InputDecoration(hintText: "ابحث عن سورة...", prefixIcon: Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))), Expanded(child: ListView.builder(itemCount: 114, itemBuilder: (c, i) { if (q.isNotEmpty &&!surahNames[i].contains(q)) return SizedBox.shrink(); return Card(margin: EdgeInsets.symmetric(horizontal: 10, vertical: 4), child: ListTile(leading: CircleAvatar(backgroundColor: Color(0xFF0F2C2A), child: Text("${i+1}", style: TextStyle(color: Color(0xFFD4AF37), fontSize: 12))), title: Text("سورة ${surahNames[i]}"), subtitle: Text("صفحة ${surahStartPages[i]}"), onTap: () => widget.onTap(surahStartPages[i]))); })) ])); } }
class BookmarkPage extends StatefulWidget {
  final int savedPage;
  final Function(int) onGo;
  const BookmarkPage({super.key, required this.savedPage, required this.onGo});
  @override State<BookmarkPage> createState() => _BookmarkPageState();
}

class _BookmarkPageState extends State<BookmarkPage> with RouteAware {
  List<int> allBookmarks = [];

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  // هذا هو السحر - كل ما ترجع لصفحة الحفظ بيعمل تحديث
  @override
  void didPopNext() {
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('bookmarks') ?? [];
    if (mounted) {
      setState(() {
        allBookmarks = list.map((e) => int.tryParse(e) ?? 0).where((e) => e > 0).toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFBF3DB),
      appBar: AppBar(
        backgroundColor: Color(0xFF0F2C2A),
        title: Text('علامة الحفظ', style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: allBookmarks.isEmpty ? 2 : allBookmarks.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Card(
              color: Color(0xFF0F2C2A),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: Icon(Icons.auto_stories, color: Color(0xFFD4AF37)),
                title: Text('آخر قراءة - صفحة ${widget.savedPage}', style: TextStyle(color: Colors.white)),
                onTap: () => widget.onGo(widget.savedPage),
              ),
            );
          }
          if (allBookmarks.isEmpty) {
            return Padding(
              padding: EdgeInsets.only(top: 40),
              child: Center(child: Text('لا يوجد صفحات محفوظة أخرى', style: TextStyle(fontSize: 16))),
            );
          }
          final page = allBookmarks.reversed.toList()[index - 1];
          return Card(
            margin: EdgeInsets.only(top: 8),
            color: Color(0xFF0F2C2A),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: Icon(Icons.bookmark, color: Color(0xFFD4AF37)),
              title: Text('صفحة $page محفوظة', style: TextStyle(color: Colors.white)),
              subtitle: Text('صفحة $page', style: TextStyle(color: Colors.white70)),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
              onTap: () async {
                await widget.onGo(page);
                _loadBookmarks();
              },
            ),
          );
        },
      ),
    );
  }
  }

class JuzPage extends StatelessWidget { final Function(int) onTap; const JuzPage({super.key, required this.onTap}); @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text("الأجزاء"), backgroundColor: Color(0xFF0F2C2A), foregroundColor: Colors.white), body: ListView.builder(itemCount: 30, itemBuilder: (c, i) => Card(margin: EdgeInsets.symmetric(horizontal: 10, vertical: 4), child: ListTile(leading: CircleAvatar(backgroundColor: Color(0xFF0F2C2A), child: Icon(Icons.auto_stories, color: Color(0xFFD4AF37), size: 18)), title: Text("الجزء ${i+1}"), subtitle: Text("يبدأ من صفحة ${juzStartPages[i]}"), onTap: () => onTap(juzStartPages[i]))))); } }

class PagesGridPage extends StatelessWidget { final Function(int) onTap; const PagesGridPage({super.key, required this.onTap}); @override Widget build(BuildContext context) { final ctrl = TextEditingController(); return Scaffold(appBar: AppBar(title: Text("أرقام الصفحات"), backgroundColor: Color(0xFF0F2C2A), foregroundColor: Colors.white), body: Padding(padding: EdgeInsets.all(12), child: Column(children: [Row(children: [Expanded(child: TextField(controller: ctrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'رقم الصفحة 1-604', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), filled: true, fillColor: Colors.white))), SizedBox(width: 8), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF0F2C2A)), onPressed: () { int? p = int.tryParse(ctrl.text); if(p!=null) onTap(p); }, child: Text("اذهب", style: TextStyle(color: Color(0xFFD4AF37))))]), SizedBox(height: 12), Expanded(child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 6, childAspectRatio: 1.1, crossAxisSpacing: 6, mainAxisSpacing: 6), itemCount: 604, itemBuilder: (c, i) => InkWell(onTap: () => onTap(i+1), child: Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.black12)), child: Center(child: Text("${i+1}", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)))))))]))); } }

class SearchPage extends StatefulWidget {
  final Function(int) onTap;
  const SearchPage({super.key, required this.onTap});
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String query = "";
  List<Map<String, dynamic>> results = [];
  bool isSearching = false;

  String _normalize(String text) {
    return text
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '')
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ٱ', 'ا')
        .trim();
  }

  Future<void> _searchQuran(String q) async {
    q = q.trim();
    if (q.length < 1) {
      setState(() { query = q; results = []; });
      return;
    }
    setState(() { query = q; isSearching = true; results = []; });
    String normalizedQuery = _normalize(q);
    List<Map<String, dynamic>> temp = [];
    for (int surah = 1; surah <= 114; surah++) {
      int versesCount = quran.getVerseCount(surah);
      for (int verse = 1; verse <= versesCount; verse++) {
        String verseText = quran.getVerse(surah, verse, verseEndSymbol: false);
        String normalizedVerse = _normalize(verseText);
        if (normalizedVerse.contains(normalizedQuery)) {
          int page = quran.getPageNumber(surah, verse);
          temp.add({
            "surah": surah,
            "verse": verse,
            "text": verseText,
            "page": page,
            "surahName": quran.getSurahNameArabic(surah),
          });
          if (temp.length >= 200) break;
        }
      }
      if (temp.length >= 200) break;
    }
    setState(() { results = temp; isSearching = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E8),
      appBar: AppBar(title: const Text("البحث في القرآن"), backgroundColor: const Color(0xFF0F2C2A), foregroundColor: Colors.white),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              autofocus: true,
              onChanged: _searchQuran,
              decoration: InputDecoration(
                hintText: "ابحث عن آية: الله، الرحمن...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          Expanded(
            child: query.isEmpty
                ? const Center(child: Text("اكتب كلمة أو جملة من القرآن"))
                : isSearching
                ? const Center(child: CircularProgressIndicator())
                : results.isEmpty
                ? Center(child: Text("لا يوجد نتائج لـ \"$query\""))
                : ListView.builder(
              itemCount: results.length,
              itemBuilder: (c, i) {
                final r = results[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(r["text"], style: const TextStyle(fontSize: 18, height: 1.6), textAlign: TextAlign.right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MushafReader(startPage: r["page"]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
class DuaKhatmPage extends StatelessWidget {
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("دعاء ختم القرآن"), backgroundColor: Color(0xFF0F2C2A), foregroundColor: Colors.white), body: SingleChildScrollView(padding: EdgeInsets.all(20), child: Text("اللهم ارحمني بالقرآن واجعله لي إماما ونورا وهدى ورحمة، اللهم ذكرني منه ما نسيت وعلمني منه ما جهلت وارزقني تلاوته آناء الليل وأطراف النهار واجعله لي حجة يا رب العالمين.", style: TextStyle(fontSize: 20, height: 2), textAlign: TextAlign.center)));
  }
}
class EhdahFinalPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("إهداء"),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "قال تعالى: وَقُلْ رَبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا ",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text(
                "هذا التطبيق إهداء لروح والدي الغالي\n\nاللهم اجعل القرآن شفيعاً له، واجعل كل من قرأ منه حرفاً في ميزان حسناته\nاللهم اغفر لأبي، وارحمه، وعافه واعف عنه وأكرم نزله، ووسع مدخله\nاللهم اجعل قبره روضة من رياض الجنة واجمعني به في الفردوس الأعلى",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, height: 1.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// 4. الأذكار
List<String> sabahAzkar = [
  "أصبحنا وأصبح الملك لله والحمد لله لا إله إلا الله وحده لا شريك له له الملك وله الحمد وهو على كل شيء قدير رب أسألك خير ما في هذا اليوم وخير ما بعده وأعوذ بك من شر ما في هذا اليوم وشر ما بعده رب أعوذ بك من الكسل وسوء الكبر رب أعوذ بك من عذاب في النار وعذاب في القبر",
  "اللهم بك أصبحنا وبك أمسينا وبك نحيا وبك نموت وإليك النشور",
  "اللهم أنت ربي لا إله إلا أنت خلقتني وأنا عبدك وأنا على عهدك ووعدك ما استطعت أعوذ بك من شر ما صنعت أبوء لك بنعمتك علي وأبوء بذنبي فاغفر لي فإنه لا يغفر الذنوب إلا أنت",
  "اللهم إني أصبحت أشهدك وأشهد حملة عرشك وملائكتك وجميع خلقك أنك أنت الله لا إله إلا أنت وحدك لا شريك لك وأن محمدا عبدك ورسولك - 4 مرات",
  "اللهم ما أصبح بي من نعمة أو بأحد من خلقك فمنك وحدك لا شريك لك فلك الحمد ولك الشكر",
  "حسبي الله لا إله إلا هو عليه توكلت وهو رب العرش العظيم - 7 مرات",
  "بسم الله الذي لا يضر مع اسمه شيء في الأرض ولا في السماء وهو السميع العليم - 3 مرات",
  "اللهم عافني في بدني اللهم عافني في سمعي اللهم عافني في بصري لا إله إلا أنت - 3 مرات",
  "اللهم إني أعوذ بك من الكفر والفقر وأعوذ بك من عذاب القبر لا إله إلا أنت - 3 مرات",
  "يا حي يا قيوم برحمتك أستغيث أصلح لي شأني كله ولا تكلني إلى نفسي طرفة عين",
  "أصبحنا على فطرة الإسلام وعلى كلمة الإخلاص وعلى دين نبينا محمد وعلى ملة أبينا إبراهيم حنيفا مسلما وما كان من المشركين",
  "سبحان الله وبحمده - 100 مرة",
  "لا إله إلا الله وحده لا شريك له له الملك وله الحمد وهو على كل شيء قدير - 100 مرة",
  "سبحان الله وبحمده عدد خلقه ورضا نفسه وزنة عرشه ومداد كلماته - 3 مرات",
  "اللهم إني أسألك علما نافعا ورزقا طيبا وعملا متقبلا",
  "أستغفر الله وأتوب إليه - 100 مرة",
  "اللهم صل وسلم على نبينا محمد - 10 مرات",
  "آية الكرسي: الله لا إله إلا هو الحي القيوم",
  "سورة الإخلاص والفلق والناس - 3 مرات"
];

List<String> masaaAzkar = [
  "أمسينا وأمسى الملك لله والحمد لله لا إله إلا الله وحده لا شريك له له الملك وله الحمد وهو على كل شيء قدير رب أسألك خير ما في هذه الليلة وخير ما بعدها وأعوذ بك من شر ما في هذه الليلة وشر ما بعدها",
  "اللهم بك أمسينا وبك أصبحنا وبك نحيا وبك نموت وإليك المصير",
  "اللهم إني أمسيت أشهدك وأشهد حملة عرشك وملائكتك وجميع خلقك أنك أنت الله لا إله إلا أنت وحدك لا شريك لك - 4 مرات",
  "اللهم ما أمسى بي من نعمة أو بأحد من خلقك فمنك وحدك لا شريك لك فلك الحمد ولك الشكر",
  "حسبي الله لا إله إلا هو عليه توكلت وهو رب العرش العظيم - 7 مرات",
  "بسم الله الذي لا يضر مع اسمه شيء في الأرض ولا في السماء وهو السميع العليم - 3 مرات",
  "أعوذ بكلمات الله التامات من شر ما خلق - 3 مرات",
  "اللهم عافني في بدني اللهم عافني في سمعي اللهم عافني في بصري - 3 مرات",
  "اللهم إني أعوذ بك من الكفر والفقر وأعوذ بك من عذاب القبر - 3 مرات",
  "يا حي يا قيوم برحمتك أستغيث أصلح لي شأني كله",
  "أمسينا على فطرة الإسلام وعلى كلمة الإخلاص",
  "سبحان الله وبحمده - 100 مرة",
  "لا إله إلا الله وحده لا شريك له له الملك وله الحمد وهو على كل شيء قدير - 100 مرة",
  "اللهم صل وسلم على نبينا محمد - 10 مرات",
  "أستغفر الله وأتوب إليه - 100 مرة",
  "آية الكرسي وسورة الإخلاص والفلق والناس - 3 مرات"
];

class AzkarPage extends StatelessWidget {
  final String title; final List<String> azkar;
  AzkarPage({required this.title, required this.azkar});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(title), backgroundColor: Color(0xFF0F2C2A)), body: ListView(children: azkar.map((z) => Card(margin: EdgeInsets.all(12), child: Padding(padding: EdgeInsets.all(16), child: Text(z, style: TextStyle(fontSize: 19, height: 1.8))))).toList()));
  }
}

// 5. المسبحة
class TasbeehChoicePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("المسبحة"), backgroundColor: Color(0xFF0F2C2A)),
      body: Column(children: [
        Expanded(child: InkWell(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TimedTasbeehPage())), child: Container(margin: EdgeInsets.all(16), decoration: BoxDecoration(color: Color(0xFF0F2C2A), borderRadius: BorderRadius.circular(20)), child: Center(child: Text("مسبحة مؤقتة", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 22)))))),
        Expanded(child: InkWell(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FreeTasbeehPage())), child: Container(margin: EdgeInsets.all(16), decoration: BoxDecoration(color: Color(0xFFD4AF37), borderRadius: BorderRadius.circular(20)), child: Center(child: Text("مسبحة حرة", textAlign: TextAlign.center, style: TextStyle(color: Colors.black, fontSize: 22)))))),
      ]),
    );
  }
}

class TimedTasbeehPage extends StatefulWidget {
  @override
  _TimedTasbeehPageState createState() => _TimedTasbeehPageState();
}

class _TimedTasbeehPageState extends State<TimedTasbeehPage> {
  int count = 0; int stage = 0;
  bool showTaqabbal = false;
  bool isPressed = false;
  List<String> words = ["سبحان الله", "الحمد لله", "الله أكبر"];
  void increment() {
    setState(() {
      isPressed = true;
    });

    Future.delayed(const Duration(milliseconds: 150), () {
      setState(() {
        isPressed = false;
        if (count < 33) {
          count++;
          if (count == 33) {
            HapticFeedback.heavyImpact();
          }
        } else {
          count = 1;
          if (stage < 2) {
            stage++;
            showTaqabbal = false;
          } else {
            stage = 0;
            showTaqabbal = true;
            Future.delayed(const Duration(seconds: 3), () {
              if (mounted) {
                setState(() {
                  showTaqabbal = false;
                });
              }
            });
          }
        }
      });
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F3E8),
      appBar: AppBar(title: Text("مسبحة مؤقتة"), backgroundColor: Color(0xFF0F2C2A)),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        GestureDetector(onTap: increment, child: Container(width: 220, height: 220, decoration: BoxDecoration(color: Color(0xFF0F2C2A), shape: BoxShape.circle, boxShadow: [BoxShadow(blurRadius: 15, color: Colors.black26)]), child: Center(child: Text("$count", style: TextStyle(color: Colors.white, fontSize: 70, fontWeight: FontWeight.bold))))),
        SizedBox(height: 30),
        Text(words[stage], style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        if (showTaqabbal)
          Text('تقبل الله', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.green)),
      ])),
    );
  }
}

class FreeTasbeehPage extends StatefulWidget {
  @override
  _FreeTasbeehPageState createState() => _FreeTasbeehPageState();
}

class _FreeTasbeehPageState extends State<FreeTasbeehPage> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F3E8),
      appBar: AppBar(title: Text("مسبحة حرة"), backgroundColor: Color(0xFF0F2C2A)),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        GestureDetector(onTap: () { setState(() => count++); }, child: Container(width: 220, height: 220, decoration: BoxDecoration(color: Color(0xFFD4AF37), shape: BoxShape.circle), child: Center(child: Text("$count", style: TextStyle(fontSize: 70, fontWeight: FontWeight.bold))))),
        SizedBox(height: 20),
        ElevatedButton(onPressed: () => setState(() => count = 0), child: Text("تصفير")),
      ])),
    );
  }
}