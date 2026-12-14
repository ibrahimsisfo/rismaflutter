import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const DramaPickApp());

// ===================== MODEL & DATA =====================

class Drama {
  final int id;
  String judul;
  String negara; // 'Drakor' atau 'Dracin'
  String genre;
  int tahun;
  int episode;
  double skor; // skor rekomendasi (contoh, bisa diedit admin)
  String pemeran;
  String sinopsis;
  String poster; // path asset (assets/posters/x.jpg) atau link http
  Color warna;

  Drama({
    required this.id,
    required this.judul,
    required this.negara,
    required this.genre,
    required this.tahun,
    required this.episode,
    required this.skor,
    required this.pemeran,
    required this.sinopsis,
    required this.warna,
    this.poster = '',
  });
}

int idBerikut = 17;

// Data contoh: admin bisa menambah, mengedit, dan menghapus dari panel admin.
final List<Drama> daftarDrama = [
  Drama(
    id: 1,
    judul: 'Crash Landing on You',
    negara: 'Drakor',
    genre: 'Romantis',
    tahun: 2019,
    episode: 16,
    skor: 8.7,
    pemeran: 'Hyun Bin, Son Ye-jin',
    sinopsis:
        'Seorang pewaris dari Korea Selatan mendarat darurat di Korea Utara setelah kecelakaan paralayang, lalu bertemu seorang kapten tentara yang menyembunyikannya.',
    warna: const Color(0xFFE91E63),
    poster: 'assets/posters/crash-landing-on-you.jpg',
  ),
  Drama(
    id: 2,
    judul: 'Goblin',
    negara: 'Drakor',
    genre: 'Fantasi',
    tahun: 2016,
    episode: 16,
    skor: 8.6,
    pemeran: 'Gong Yoo, Kim Go-eun, Lee Dong-wook',
    sinopsis:
        'Seorang goblin abadi mencari pengantin manusia yang bisa mengakhiri hidupnya yang sangat panjang.',
    warna: const Color(0xFF3F51B5),
    poster: 'assets/posters/goblin.jpg',
  ),
  Drama(
    id: 3,
    judul: 'Descendants of the Sun',
    negara: 'Drakor',
    genre: 'Romantis',
    tahun: 2016,
    episode: 16,
    skor: 8.2,
    pemeran: 'Song Joong-ki, Song Hye-kyo',
    sinopsis:
        'Kisah cinta seorang kapten pasukan khusus dan seorang dokter di tengah misi kemanusiaan.',
    warna: const Color(0xFF607D8B),
    poster: 'assets/posters/descendants-of-the-sun.jpg',
  ),
  Drama(
    id: 4,
    judul: 'Business Proposal',
    negara: 'Drakor',
    genre: 'Komedi',
    tahun: 2022,
    episode: 12,
    skor: 8.1,
    pemeran: 'Ahn Hyo-seop, Kim Se-jeong',
    sinopsis:
        'Seorang wanita menggantikan temannya di kencan buta, dan ternyata lawan kencannya adalah atasannya sendiri.',
    warna: const Color(0xFFFF7043),
    poster: 'assets/posters/business-proposal.jpg',
  ),
  Drama(
    id: 5,
    judul: 'True Beauty',
    negara: 'Drakor',
    genre: 'Sekolah',
    tahun: 2020,
    episode: 16,
    skor: 7.8,
    pemeran: 'Moon Ga-young, Cha Eun-woo',
    sinopsis:
        'Gadis yang minder dengan wajah aslinya belajar merias diri dan menjadi populer di sekolah barunya.',
    warna: const Color(0xFFAB47BC),
    poster: 'assets/posters/true-beauty.jpg',
  ),
  Drama(
    id: 6,
    judul: 'Vincenzo',
    negara: 'Drakor',
    genre: 'Aksi',
    tahun: 2021,
    episode: 20,
    skor: 8.4,
    pemeran: 'Song Joong-ki, Jeon Yeo-been',
    sinopsis:
        'Pengacara mafia Korea-Italia kembali ke Korea dan melawan konglomerat yang korup dengan caranya sendiri.',
    warna: const Color(0xFF424242),
    poster: 'assets/posters/vincenzo.jpg',
  ),
  Drama(
    id: 7,
    judul: 'It\'s Okay to Not Be Okay',
    negara: 'Drakor',
    genre: 'Drama',
    tahun: 2020,
    episode: 16,
    skor: 8.7,
    pemeran: 'Kim Soo-hyun, Seo Ye-ji',
    sinopsis:
        'Seorang pekerja psikiatri dan penulis buku anak bertemu, lalu saling menyembuhkan luka masa lalu.',
    warna: const Color(0xFF009688),
    poster: 'assets/posters/its-okay-to-not-be-okay.jpg',
  ),
  Drama(
    id: 8,
    judul: 'Itaewon Class',
    negara: 'Drakor',
    genre: 'Drama',
    tahun: 2020,
    episode: 16,
    skor: 8.2,
    pemeran: 'Park Seo-joon, Kim Da-mi',
    sinopsis:
        'Pemuda yang menyimpan dendam membuka kedai di Itaewon dan bertekad menjatuhkan perusahaan besar.',
    warna: const Color(0xFFD84315),
    poster: 'assets/posters/itaewon-class.jpg',
  ),
  Drama(
    id: 9,
    judul: 'The Untamed',
    negara: 'Dracin',
    genre: 'Fantasi',
    tahun: 2019,
    episode: 50,
    skor: 8.9,
    pemeran: 'Xiao Zhan, Wang Yibo',
    sinopsis:
        'Dua kultivator dengan persahabatan yang kuat mengungkap misteri masa lalu di dunia kultivasi.',
    warna: const Color(0xFF8E24AA),
    poster: 'assets/posters/the-untamed.jpg',
  ),
  Drama(
    id: 10,
    judul: 'Eternal Love',
    negara: 'Dracin',
    genre: 'Fantasi',
    tahun: 2017,
    episode: 58,
    skor: 8.1,
    pemeran: 'Yang Mi, Mark Chao',
    sinopsis:
        'Kisah cinta dua dewa yang terjalin lintas tiga kehidupan di dunia para dewa.',
    warna: const Color(0xFFEC407A),
    poster: 'assets/posters/eternal-love.jpg',
  ),
  Drama(
    id: 11,
    judul: 'Love Between Fairy and Devil',
    negara: 'Dracin',
    genre: 'Fantasi',
    tahun: 2022,
    episode: 36,
    skor: 8.3,
    pemeran: 'Dylan Wang, Esther Yu',
    sinopsis:
        'Kisah fantasi tentang seorang peri dan pria misterius yang kekuatannya tersegel.',
    warna: const Color(0xFF5C6BC0),
    poster: 'assets/posters/love-between-fairy-and-devil.jpg',
  ),
  Drama(
    id: 12,
    judul: 'Hidden Love',
    negara: 'Dracin',
    genre: 'Sekolah',
    tahun: 2023,
    episode: 25,
    skor: 8.3,
    pemeran: 'Zhao Lusi, Chen Zheyuan',
    sinopsis:
        'Cinta diam-diam seorang gadis pada teman kakaknya, tumbuh dari masa sekolah hingga dewasa.',
    warna: const Color(0xFF26A69A),
    poster: 'assets/posters/hidden-love.jpg',
  ),
  Drama(
    id: 13,
    judul: 'Go Go Squid!',
    negara: 'Dracin',
    genre: 'Romantis',
    tahun: 2019,
    episode: 41,
    skor: 8.2,
    pemeran: 'Yang Zi, Li Xian',
    sinopsis:
        'Kisah cinta antara mahasiswi ilmu komputer dan seorang pemain e-sports profesional.',
    warna: const Color(0xFF0288D1),
    poster: 'assets/posters/go-go-squid.jpg',
  ),
  Drama(
    id: 14,
    judul: 'The Story of Yanxi Palace',
    negara: 'Dracin',
    genre: 'Sejarah',
    tahun: 2018,
    episode: 70,
    skor: 8.0,
    pemeran: 'Wu Jinyan, Qin Lan',
    sinopsis:
        'Seorang pelayan istana yang cerdik naik pangkat di tengah intrik kehidupan harem kekaisaran.',
    warna: const Color(0xFFBF360C),
    poster: 'assets/posters/yanxi-palace.jpg',
  ),
  Drama(
    id: 15,
    judul: 'Love O2O',
    negara: 'Dracin',
    genre: 'Romantis',
    tahun: 2016,
    episode: 30,
    skor: 7.6,
    pemeran: 'Yang Yang, Zheng Shuang',
    sinopsis:
        'Kisah cinta yang bermula dari dunia game online dan berlanjut ke dunia nyata.',
    warna: const Color(0xFF00897B),
    poster: 'assets/posters/love-o2o.jpg',
  ),
  Drama(
    id: 16,
    judul: 'Till the End of the Moon',
    negara: 'Dracin',
    genre: 'Fantasi',
    tahun: 2023,
    episode: 40,
    skor: 7.9,
    pemeran: 'Luo Yunxi, Bai Lu',
    sinopsis:
        'Drama fantasi kostum tentang cinta, takdir, dan pengkhianatan lintas kehidupan.',
    warna: const Color(0xFF283593),
    poster: 'assets/posters/till-the-end-of-the-moon.jpg',
  ),
];

const List<String> daftarNegara = ['Semua', 'Drakor', 'Dracin'];
const List<String> daftarGenre = [
  'Semua',
  'Romantis',
  'Komedi',
  'Fantasi',
  'Aksi',
  'Sejarah',
  'Sekolah',
  'Drama',
];

const List<Color> paletWarna = [
  Color(0xFFE91E63),
  Color(0xFF3F51B5),
  Color(0xFF009688),
  Color(0xFFFF9800),
  Color(0xFF795548),
  Color(0xFF8E24AA),
  Color(0xFF0277BD),
  Color(0xFF607D8B),
];

// ===================== STATE GLOBAL =====================

// Akun & sesi login (disimpan di memori, hilang saat aplikasi ditutup)
final Map<String, String> akunTerdaftar = {
  'demo@dramapick.com': 'demo123',
  'admin@dramapick.com': 'admin123',
};
final Map<String, String> peranAkun = {
  'demo@dramapick.com': 'pengguna',
  'admin@dramapick.com': 'admin',
};
final ValueNotifier<String?> userAktif = ValueNotifier<String?>(null);

final ValueNotifier<List<Drama>> favorit = ValueNotifier<List<Drama>>([]);
final Map<String, List<Drama>> favoritTersimpan = {};
final Map<String, int> ratingUser = {};
final ValueNotifier<int> ratingVersi = ValueNotifier<int>(0);

// Ulasan: id drama -> (email pengguna -> isi ulasan)
final Map<int, Map<String, String>> ulasanDrama = {};
final ValueNotifier<int> katalogVersi = ValueNotifier<int>(0);

final ValueNotifier<ThemeMode> modeTema = ValueNotifier<ThemeMode>(
  ThemeMode.light,
);
final ValueNotifier<int> tabAktif = ValueNotifier<int>(0);

void masuk(String email) {
  favorit.value = List<Drama>.from(favoritTersimpan[email] ?? []);
  tabAktif.value = 0;
  userAktif.value = email;
}

void keluar() {
  final email = userAktif.value;
  if (email != null) favoritTersimpan[email] = List<Drama>.from(favorit.value);
  favorit.value = [];
  tabAktif.value = 0;
  userAktif.value = null;
}

void ubahFavorit(BuildContext context, Drama d) {
  final suka = favorit.value.contains(d);
  if (suka) {
    favorit.value = favorit.value.where((x) => x != d).toList();
  } else {
    favorit.value = [...favorit.value, d];
  }
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        suka ? '${d.judul} dihapus dari favorit' : '${d.judul} masuk favorit',
      ),
      duration: const Duration(seconds: 1),
    ),
  );
}

void hapusDrama(Drama d) {
  daftarDrama.remove(d);
  favorit.value = favorit.value.where((x) => x != d).toList();
  favoritTersimpan.updateAll((k, v) => v.where((x) => x != d).toList());
  katalogVersi.value++;
}

int ratingSaya(Drama d) => ratingUser['${userAktif.value}::${d.id}'] ?? 0;

void setRatingSaya(Drama d, int r) {
  ratingUser['${userAktif.value}::${d.id}'] = r;
  ratingVersi.value++;
}

List<Drama> urutSkor() {
  final list = List<Drama>.from(daftarDrama);
  list.sort((a, b) => b.skor.compareTo(a.skor));
  return list;
}

// ===================== APP =====================

class DramaPickApp extends StatelessWidget {
  const DramaPickApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: modeTema,
      builder: (_, mode, __) => MaterialApp(
        title: 'DramaPick',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.dark,
          ),
        ),
        themeMode: mode,
        home: ValueListenableBuilder<String?>(
          valueListenable: userAktif,
          builder: (_, user, __) => user == null
              ? const LoginPage()
              : (peranAkun[user] == 'admin'
                    ? const AdminPage()
                    : const MainPage()),
        ),
      ),
    );
  }
}

// ===================== HALAMAN UTAMA + NAVBAR =====================

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _index = tabAktif.value;

  @override
  void initState() {
    super.initState();
    tabAktif.addListener(_sinkron);
  }

  @override
  void dispose() {
    tabAktif.removeListener(_sinkron);
    super.dispose();
  }

  void _sinkron() {
    if (mounted) setState(() => _index = tabAktif.value);
  }

  final List<Widget> _pages = const [
    BerandaPage(),
    JelajahPage(),
    FavoritPage(),
    ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => tabAktif.value = i,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Jelajah',
          ),
          NavigationDestination(
            icon: ValueListenableBuilder<List<Drama>>(
              valueListenable: favorit,
              builder: (_, list, __) => Badge(
                label: Text('${list.length}'),
                isLabelVisible: list.isNotEmpty,
                child: const Icon(Icons.favorite_border),
              ),
            ),
            selectedIcon: const Icon(Icons.favorite),
            label: 'Favorit',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// ===================== WIDGET BERSAMA =====================

Widget gambarPoster(Drama d, Widget fallback) {
  final g = d.poster;
  if (g.isEmpty) return fallback;
  if (g.startsWith('http')) {
    return Image.network(
      g,
      fit: BoxFit.cover,
      errorBuilder: (c, e, st) => fallback,
    );
  }
  // Coba beberapa kemungkinan nama file: .jpg, .jpeg, .png, .jpg.jpeg
  final dasar = g.replaceAll(RegExp(r'\.(jpg|jpeg|png)$'), '');
  final kandidat = <String>{
    g,
    '$dasar.jpg',
    '$dasar.jpeg',
    '$dasar.png',
    '$dasar.jpg.jpeg',
  }.toList();
  Widget coba(int i) => Image.asset(
    kandidat[i],
    fit: BoxFit.cover,
    errorBuilder: (c, e, st) =>
        i + 1 < kandidat.length ? coba(i + 1) : fallback,
  );
  return coba(0);
}

class PosterDrama extends StatelessWidget {
  final Drama drama;
  const PosterDrama({super.key, required this.drama});

  Widget _fallback() {
    final gelap = HSLColor.fromColor(drama.warna).withLightness(0.2).toColor();
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [drama.warna, gelap],
        ),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.movie_outlined, color: Colors.white70, size: 30),
          const SizedBox(height: 8),
          Text(
            drama.judul,
            textAlign: TextAlign.center,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 3)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            gambarPoster(drama, _fallback()),
            Positioned(
              top: 6,
              left: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  drama.negara,
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MiniPoster extends StatelessWidget {
  final Drama drama;
  const MiniPoster({super.key, required this.drama});

  @override
  Widget build(BuildContext context) {
    final fb = Container(
      color: drama.warna,
      child: const Icon(Icons.movie_outlined, color: Colors.white70),
    );
    return SizedBox(
      width: 44,
      height: 62,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: gambarPoster(drama, fb),
      ),
    );
  }
}

class KartuDrama extends StatelessWidget {
  final Drama drama;
  const KartuDrama({super.key, required this.drama});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailPage(drama: drama)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 2 / 3,
            child: PosterDrama(drama: drama),
          ),
          const SizedBox(height: 8),
          Text(
            drama.judul,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Row(
            children: [
              const Icon(Icons.star, size: 14, color: Colors.amber),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  '${drama.skor.toStringAsFixed(1)} • ${drama.genre}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class KartuStatistik extends StatelessWidget {
  final String label;
  final String nilai;
  final IconData ikon;
  const KartuStatistik({
    super.key,
    required this.label,
    required this.nilai,
    required this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(ikon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 6),
            Text(label, style: TextStyle(color: Colors.grey.shade600)),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                nilai,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================== BERANDA (CAROUSEL) =====================

class PromoBanner {
  final String judul;
  final String sub;
  final Color warna;
  final String negara; // 'Semua', 'Drakor', 'Dracin'
  final String genre; // 'Semua' atau nama genre
  final bool teratas; // true = tampilkan skor tertinggi

  const PromoBanner(
    this.judul,
    this.sub,
    this.warna,
    this.negara,
    this.genre, [
    this.teratas = false,
  ]);
}

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final PageController _controller = PageController(viewportFraction: 0.9);
  Timer? _timer;
  int _current = 0;

  static const List<PromoBanner> _banners = [
    PromoBanner(
      'Drakor Romantis',
      'Kisah cinta yang bikin baper',
      Color(0xFFE91E63),
      'Drakor',
      'Romantis',
    ),
    PromoBanner(
      'Dracin Fantasi',
      'Dunia kultivasi dan dewa-dewi',
      Color(0xFF7E57C2),
      'Dracin',
      'Fantasi',
    ),
    PromoBanner(
      'Skor Tertinggi',
      'Drama pilihan dengan skor terbaik',
      Color(0xFF3949AB),
      'Semua',
      'Semua',
      true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_controller.hasClients) return;
      final next = (_current + 1) % _banners.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Widget _bagian(String judul, List<Drama> list) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
          child: Text(
            judul,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 270,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) =>
                SizedBox(width: 130, child: KartuDrama(drama: list[i])),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final teratas = urutSkor().take(6).toList();
    final drakor = urutSkor()
        .where((d) => d.negara == 'Drakor')
        .take(3)
        .toList();
    final dracin = urutSkor()
        .where((d) => d.negara == 'Dracin')
        .take(3)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('DramaPick'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () =>
                showSearch(context: context, delegate: DramaSearchDelegate()),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          SizedBox(
            height: 160,
            child: PageView.builder(
              controller: _controller,
              itemCount: _banners.length,
              onPageChanged: (i) => setState(() => _current = i),
              itemBuilder: (_, i) {
                final b = _banners[i];
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => PromoPage(banner: b)),
                  ),
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 8,
                    ),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [
                          b.warna,
                          HSLColor.fromColor(
                            b.warna,
                          ).withLightness(0.28).toColor(),
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          b.judul,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          b.sub,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Lihat sekarang  ›',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_banners.length, (i) {
              final aktif = i == _current;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: aktif ? 18 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: aktif
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          _bagian('Sedang Hangat', teratas),
          _bagian('Rekomendasi Drakor', drakor),
          _bagian('Rekomendasi Dracin', dracin),
        ],
      ),
    );
  }
}

class PromoPage extends StatelessWidget {
  final PromoBanner banner;
  const PromoPage({super.key, required this.banner});

  List<Drama> get _daftar {
    if (banner.teratas) return urutSkor().take(6).toList();
    return daftarDrama
        .where(
          (d) =>
              (banner.negara == 'Semua' || d.negara == banner.negara) &&
              (banner.genre == 'Semua' || d.genre == banner.genre),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = _daftar;
    return Scaffold(
      appBar: AppBar(title: Text(banner.judul)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: banner.warna,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  banner.judul,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(banner.sub, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          if (list.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: Text('Belum ada drama di kategori ini')),
            ),
          for (final d in list)
            ListTile(
              leading: MiniPoster(drama: d),
              title: Text(d.judul),
              subtitle: Text('${d.negara} • ${d.genre} • ${d.tahun}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, size: 16, color: Colors.amber),
                  const SizedBox(width: 2),
                  Text(d.skor.toStringAsFixed(1)),
                ],
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailPage(drama: d)),
              ),
            ),
        ],
      ),
    );
  }
}

// ===================== JELAJAH =====================

class JelajahPage extends StatefulWidget {
  const JelajahPage({super.key});

  @override
  State<JelajahPage> createState() => _JelajahPageState();
}

class _JelajahPageState extends State<JelajahPage> {
  String _negara = 'Semua';
  String _genre = 'Semua';

  Widget _barisChip(
    List<String> opsi,
    String dipilih,
    void Function(String) ubah,
  ) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        itemCount: opsi.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) => ChoiceChip(
          label: Text(opsi[i]),
          selected: dipilih == opsi[i],
          onSelected: (_) => setState(() => ubah(opsi[i])),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasil = daftarDrama
        .where(
          (d) =>
              (_negara == 'Semua' || d.negara == _negara) &&
              (_genre == 'Semua' || d.genre == _genre),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jelajah'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () =>
                showSearch(context: context, delegate: DramaSearchDelegate()),
          ),
        ],
      ),
      body: Column(
        children: [
          _barisChip(daftarNegara, _negara, (v) => _negara = v),
          _barisChip(daftarGenre, _genre, (v) => _genre = v),
          Expanded(
            child: hasil.isEmpty
                ? const Center(child: Text('Belum ada drama untuk filter ini'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: hasil.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.54,
                        ),
                    itemBuilder: (_, i) => KartuDrama(drama: hasil[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

// ===================== PENCARIAN =====================

class DramaSearchDelegate extends SearchDelegate<void> {
  DramaSearchDelegate()
    : super(searchFieldLabel: 'Cari judul, pemeran, atau genre');

  List<Drama> _cari() {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return daftarDrama;
    return daftarDrama
        .where(
          (d) =>
              d.judul.toLowerCase().contains(q) ||
              d.pemeran.toLowerCase().contains(q) ||
              d.genre.toLowerCase().contains(q) ||
              d.negara.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  List<Widget>? buildActions(BuildContext context) => [
    if (query.isNotEmpty)
      IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () => close(context, null),
  );

  @override
  Widget buildResults(BuildContext context) => _hasil(context);

  @override
  Widget buildSuggestions(BuildContext context) => _hasil(context);

  Widget _hasil(BuildContext context) {
    final hasil = _cari();
    if (hasil.isEmpty) {
      return const Center(child: Text('Drama tidak ditemukan'));
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: hasil.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (_, i) {
        final d = hasil[i];
        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: MiniPoster(drama: d),
          title: Text(d.judul),
          subtitle: Text(
            '${d.negara} • ${d.genre} • ${d.pemeran}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Text('★ ${d.skor.toStringAsFixed(1)}'),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailPage(drama: d)),
          ),
        );
      },
    );
  }
}

// ===================== FAVORIT =====================

class FavoritPage extends StatelessWidget {
  const FavoritPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorit')),
      body: ValueListenableBuilder<List<Drama>>(
        valueListenable: favorit,
        builder: (context, list, _) {
          if (list.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'Belum ada drama favorit.\nKetuk ikon hati di halaman detail untuk menyimpan.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.54,
            ),
            itemBuilder: (_, i) => KartuDrama(drama: list[i]),
          );
        },
      ),
    );
  }
}

// ===================== DETAIL =====================

class DetailPage extends StatelessWidget {
  final Drama drama;
  const DetailPage({super.key, required this.drama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(drama.judul),
        actions: [
          ValueListenableBuilder<List<Drama>>(
            valueListenable: favorit,
            builder: (context, list, _) {
              final suka = list.contains(drama);
              return IconButton(
                tooltip: suka ? 'Hapus dari favorit' : 'Tambah ke favorit',
                icon: Icon(
                  suka ? Icons.favorite : Icons.favorite_border,
                  color: suka ? Colors.red : null,
                ),
                onPressed: () => ubahFavorit(context, drama),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: SizedBox(
              width: 180,
              height: 270,
              child: PosterDrama(drama: drama),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            drama.judul,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              Chip(
                label: Text(drama.negara),
                visualDensity: VisualDensity.compact,
              ),
              Chip(
                label: Text(drama.genre),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber),
              const SizedBox(width: 4),
              Text(
                drama.skor.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 12),
              Text('${drama.tahun} • ${drama.episode} episode'),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Pemeran',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(drama.pemeran),
          const SizedBox(height: 16),
          const Text(
            'Sinopsis',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(drama.sinopsis),
          const SizedBox(height: 16),
          const Text(
            'Rating Anda',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          ValueListenableBuilder<int>(
            valueListenable: ratingVersi,
            builder: (_, __, ___) {
              final r = ratingSaya(drama);
              return Row(
                children: List.generate(5, (i) {
                  return IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      i < r ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 34,
                    ),
                    onPressed: () => setRatingSaya(drama, i + 1),
                  );
                }),
              );
            },
          ),
          const SizedBox(height: 16),
          BagianUlasan(drama: drama),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ValueListenableBuilder<List<Drama>>(
            valueListenable: favorit,
            builder: (context, list, _) {
              final suka = list.contains(drama);
              return FilledButton.icon(
                icon: Icon(suka ? Icons.favorite : Icons.favorite_border),
                label: Text(suka ? 'Hapus dari Favorit' : 'Tambah ke Favorit'),
                onPressed: () => ubahFavorit(context, drama),
              );
            },
          ),
        ),
      ),
    );
  }
}

class BagianUlasan extends StatefulWidget {
  final Drama drama;
  const BagianUlasan({super.key, required this.drama});

  @override
  State<BagianUlasan> createState() => _BagianUlasanState();
}

class _BagianUlasanState extends State<BagianUlasan> {
  final _ulasanC = TextEditingController();

  @override
  void initState() {
    super.initState();
    _ulasanC.text = ulasanDrama[widget.drama.id]?[userAktif.value] ?? '';
  }

  @override
  void dispose() {
    _ulasanC.dispose();
    super.dispose();
  }

  void _kirim() {
    final email = userAktif.value;
    final isi = _ulasanC.text.trim();
    if (email == null) return;
    if (isi.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tulis ulasan terlebih dahulu')),
      );
      return;
    }
    setState(() {
      ulasanDrama.putIfAbsent(widget.drama.id, () => {})[email] = isi;
    });
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Ulasan tersimpan')));
  }

  @override
  Widget build(BuildContext context) {
    final semua = ulasanDrama[widget.drama.id] ?? {};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ulasan (${semua.length})',
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _ulasanC,
          minLines: 2,
          maxLines: 4,
          maxLength: 300,
          decoration: const InputDecoration(
            hintText: 'Bagaimana pendapat Anda tentang drama ini?',
            border: OutlineInputBorder(),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton(
            onPressed: _kirim,
            child: const Text('Kirim Ulasan'),
          ),
        ),
        const SizedBox(height: 8),
        if (semua.isEmpty) const Text('Belum ada ulasan.'),
        ValueListenableBuilder<int>(
          valueListenable: ratingVersi,
          builder: (_, __, ___) {
            return Column(
              children: semua.entries.map((e) {
                final nama = e.key.split('@').first;
                final bintang = ratingUser['${e.key}::${widget.drama.id}'] ?? 0;
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(nama.isEmpty ? '?' : nama[0].toUpperCase()),
                    ),
                    title: Text(nama),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (bintang > 0)
                          Row(
                            children: List.generate(
                              5,
                              (i) => Icon(
                                i < bintang ? Icons.star : Icons.star_border,
                                color: Colors.amber,
                                size: 16,
                              ),
                            ),
                          ),
                        Text(e.value),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

// ===================== PROFIL =====================

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  void _keluar(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar'),
        content: const Text('Yakin ingin keluar dari akun?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              keluar();
            },
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ValueListenableBuilder<String?>(
        valueListenable: userAktif,
        builder: (context, email, _) {
          final nama = (email ?? 'pengguna').split('@').first;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 12),
              Center(
                child: CircleAvatar(
                  radius: 44,
                  child: Text(
                    nama.isEmpty ? '?' : nama[0].toUpperCase(),
                    style: const TextStyle(fontSize: 36),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  nama,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Center(
                child: Text(
                  email ?? '',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
              const SizedBox(height: 24),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Pengaturan'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PengaturanPage()),
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Keluar'),
                onPressed: () => _keluar(context),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ===================== PENGATURAN =====================

class PengaturanPage extends StatelessWidget {
  const PengaturanPage({super.key});

  Widget _judul(BuildContext context, String teks) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
    child: Text(
      teks,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.primary,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        children: [
          _judul(context, 'Tampilan'),
          ValueListenableBuilder<ThemeMode>(
            valueListenable: modeTema,
            builder: (_, mode, __) => SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: const Text('Mode gelap'),
              value: mode == ThemeMode.dark,
              onChanged: (v) =>
                  modeTema.value = v ? ThemeMode.dark : ThemeMode.light,
            ),
          ),
          _judul(context, 'Akun'),
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: const Text('Ubah password'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showDialog(
              context: context,
              builder: (_) => UbahPasswordDialog(pageContext: context),
            ),
          ),
          _judul(context, 'Lainnya'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Tentang aplikasi'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'DramaPick',
              applicationVersion: '1.0.0',
              applicationIcon: const Icon(Icons.movie_outlined, size: 40),
              children: const [
                Text(
                  'Aplikasi rekomendasi drama Korea dan drama China yang dibuat dengan Flutter.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class UbahPasswordDialog extends StatefulWidget {
  final BuildContext pageContext;
  const UbahPasswordDialog({super.key, required this.pageContext});

  @override
  State<UbahPasswordDialog> createState() => _UbahPasswordDialogState();
}

class _UbahPasswordDialogState extends State<UbahPasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _lamaC = TextEditingController();
  final _baruC = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _lamaC.dispose();
    _baruC.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    final email = userAktif.value;
    if (email == null || akunTerdaftar[email] != _lamaC.text) {
      setState(() => _error = 'Password lama salah');
      return;
    }
    akunTerdaftar[email] = _baruC.text;
    Navigator.pop(context);
    ScaffoldMessenger.of(
      widget.pageContext,
    ).showSnackBar(const SnackBar(content: Text('Password berhasil diubah')));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ubah password'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _lamaC,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password lama'),
              validator: (v) => (v ?? '').isEmpty ? 'Isi password lama' : null,
            ),
            TextFormField(
              controller: _baruC,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password baru'),
              validator: (v) =>
                  (v ?? '').length < 6 ? 'Password minimal 6 karakter' : null,
            ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(onPressed: _simpan, child: const Text('Simpan')),
      ],
    );
  }
}

// ===================== LOGIN =====================

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailC = TextEditingController();
  final _passC = TextEditingController();
  bool _sembunyi = true;
  bool _daftar = false;
  bool _loading = false;
  String _peran = 'pengguna';
  String? _error;

  @override
  void dispose() {
    _emailC.dispose();
    _passC.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    final email = _emailC.text.trim().toLowerCase();
    final pass = _passC.text;

    if (_daftar) {
      if (akunTerdaftar.containsKey(email)) {
        setState(() {
          _loading = false;
          _error = 'Email sudah terdaftar';
        });
        return;
      }
      akunTerdaftar[email] = pass;
      peranAkun[email] = 'pengguna';
    } else {
      if (akunTerdaftar[email] != pass) {
        setState(() {
          _loading = false;
          _error = 'Email atau password salah';
        });
        return;
      }
      final peranAsli = peranAkun[email] ?? 'pengguna';
      if (peranAsli != _peran) {
        setState(() {
          _loading = false;
          _error = _peran == 'admin'
              ? 'Akun ini bukan akun admin'
              : 'Akun ini adalah akun admin, pilih peran Admin';
        });
        return;
      }
    }
    masuk(email); // otomatis pindah ke halaman sesuai peran
  }

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(Icons.movie_outlined, size: 64, color: warna.primary),
                    const SizedBox(height: 12),
                    const Text(
                      'DramaPick',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _daftar
                          ? 'Buat akun baru'
                          : 'Temukan drakor dan dracin favoritmu',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 24),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(
                          value: 'pengguna',
                          label: Text('Pengguna'),
                          icon: Icon(Icons.person_outline),
                        ),
                        ButtonSegment(
                          value: 'admin',
                          label: Text('Admin'),
                          icon: Icon(Icons.admin_panel_settings_outlined),
                        ),
                      ],
                      selected: {_peran},
                      onSelectionChanged: (v) => setState(() {
                        _peran = v.first;
                        _error = null;
                        if (_peran == 'admin') _daftar = false;
                      }),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _emailC,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) {
                        final t = (v ?? '').trim();
                        if (!t.contains('@') || !t.contains('.')) {
                          return 'Masukkan email yang valid';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _passC,
                      obscureText: _sembunyi,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _sembunyi ? Icons.visibility_off : Icons.visibility,
                          ),
                          onPressed: () =>
                              setState(() => _sembunyi = !_sembunyi),
                        ),
                      ),
                      validator: (v) => (v ?? '').length < 6
                          ? 'Password minimal 6 karakter'
                          : null,
                      onFieldSubmitted: (_) => _submit(),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: warna.error),
                      ),
                    ],
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _loading ? null : _submit,
                      child: _loading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(_daftar ? 'Daftar' : 'Masuk'),
                    ),
                    if (_peran == 'pengguna')
                      TextButton(
                        onPressed: _loading
                            ? null
                            : () => setState(() {
                                _daftar = !_daftar;
                                _error = null;
                              }),
                        child: Text(
                          _daftar
                              ? 'Sudah punya akun? Masuk'
                              : 'Belum punya akun? Daftar',
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ===================== ADMIN =====================

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  void _keluar(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar'),
        content: const Text('Yakin ingin keluar dari akun?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              keluar();
            },
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Panel Admin'),
          actions: [
            IconButton(
              tooltip: 'Mode gelap',
              icon: const Icon(Icons.dark_mode_outlined),
              onPressed: () => modeTema.value = modeTema.value == ThemeMode.dark
                  ? ThemeMode.light
                  : ThemeMode.dark,
            ),
            IconButton(
              tooltip: 'Keluar',
              icon: const Icon(Icons.logout),
              onPressed: () => _keluar(context),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.movie_outlined), text: 'Drama'),
              Tab(icon: Icon(Icons.insights_outlined), text: 'Statistik'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [AdminDramaTab(), AdminStatistikTab()],
        ),
      ),
    );
  }
}

class AdminDramaTab extends StatefulWidget {
  const AdminDramaTab({super.key});

  @override
  State<AdminDramaTab> createState() => _AdminDramaTabState();
}

class _AdminDramaTabState extends State<AdminDramaTab> {
  Future<void> _buka([Drama? d]) async {
    final ok = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => FormDramaPage(drama: d)),
    );
    if (ok == true && mounted) setState(() {});
  }

  void _hapus(Drama d) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus drama'),
        content: Text('Hapus "${d.judul}" dari daftar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              hapusDrama(d);
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _buka(),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Drama'),
      ),
      body: daftarDrama.isEmpty
          ? const Center(child: Text('Belum ada drama'))
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              itemCount: daftarDrama.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (_, i) {
                final d = daftarDrama[i];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: MiniPoster(drama: d),
                  title: Text(d.judul),
                  subtitle: Text(
                    '${d.negara} • ${d.genre}\n${d.tahun} • ${d.episode} eps • ★ ${d.skor.toStringAsFixed(1)}',
                  ),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Edit',
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () => _buka(d),
                      ),
                      IconButton(
                        tooltip: 'Hapus',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _hapus(d),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class AdminStatistikTab extends StatelessWidget {
  const AdminStatistikTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: katalogVersi,
      builder: (context, _, __) {
        final total = daftarDrama.length;
        final kr = daftarDrama.where((d) => d.negara == 'Drakor').length;
        final cn = daftarDrama.where((d) => d.negara == 'Dracin').length;
        final rata = total == 0
            ? 0.0
            : daftarDrama.fold<double>(0, (s, d) => s + d.skor) / total;
        return GridView.count(
          crossAxisCount: 2,
          padding: const EdgeInsets.all(16),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: [
            KartuStatistik(
              label: 'Total drama',
              nilai: '$total',
              ikon: Icons.movie,
            ),
            KartuStatistik(
              label: 'Drakor',
              nilai: '$kr',
              ikon: Icons.flag_outlined,
            ),
            KartuStatistik(
              label: 'Dracin',
              nilai: '$cn',
              ikon: Icons.flag_outlined,
            ),
            KartuStatistik(
              label: 'Rata-rata skor',
              nilai: rata.toStringAsFixed(1),
              ikon: Icons.star_outline,
            ),
          ],
        );
      },
    );
  }
}

class FormDramaPage extends StatefulWidget {
  final Drama? drama;
  const FormDramaPage({super.key, this.drama});

  @override
  State<FormDramaPage> createState() => _FormDramaPageState();
}

class _FormDramaPageState extends State<FormDramaPage> {
  final _formKey = GlobalKey<FormState>();
  final _opsiGenre = daftarGenre.where((g) => g != 'Semua').toList();
  late final TextEditingController _judulC;
  late final TextEditingController _tahunC;
  late final TextEditingController _episodeC;
  late final TextEditingController _skorC;
  late final TextEditingController _pemeranC;
  late final TextEditingController _sinopsisC;
  late final TextEditingController _posterC;
  late String _negara;
  late String _genre;

  @override
  void initState() {
    super.initState();
    final d = widget.drama;
    _judulC = TextEditingController(text: d?.judul ?? '');
    _tahunC = TextEditingController(text: d == null ? '' : '${d.tahun}');
    _episodeC = TextEditingController(text: d == null ? '' : '${d.episode}');
    _skorC = TextEditingController(text: d == null ? '' : '${d.skor}');
    _pemeranC = TextEditingController(text: d?.pemeran ?? '');
    _sinopsisC = TextEditingController(text: d?.sinopsis ?? '');
    _posterC = TextEditingController(text: d?.poster ?? '');
    _negara = d?.negara ?? 'Drakor';
    _genre = d != null && _opsiGenre.contains(d.genre)
        ? d.genre
        : _opsiGenre.first;
  }

  @override
  void dispose() {
    _judulC.dispose();
    _tahunC.dispose();
    _episodeC.dispose();
    _skorC.dispose();
    _pemeranC.dispose();
    _sinopsisC.dispose();
    _posterC.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    final skor = double.parse(_skorC.text.trim().replaceAll(',', '.'));
    final pemeran = _pemeranC.text.trim();
    final sinopsis = _sinopsisC.text.trim();
    final d = widget.drama;
    if (d == null) {
      daftarDrama.add(
        Drama(
          id: idBerikut++,
          judul: _judulC.text.trim(),
          negara: _negara,
          genre: _genre,
          tahun: int.parse(_tahunC.text),
          episode: int.parse(_episodeC.text),
          skor: skor,
          pemeran: pemeran.isEmpty ? '-' : pemeran,
          sinopsis: sinopsis.isEmpty ? 'Belum ada sinopsis.' : sinopsis,
          poster: _posterC.text.trim(),
          warna: paletWarna[daftarDrama.length % paletWarna.length],
        ),
      );
    } else {
      d.judul = _judulC.text.trim();
      d.negara = _negara;
      d.genre = _genre;
      d.tahun = int.parse(_tahunC.text);
      d.episode = int.parse(_episodeC.text);
      d.skor = skor;
      d.pemeran = pemeran.isEmpty ? '-' : pemeran;
      d.sinopsis = sinopsis.isEmpty ? 'Belum ada sinopsis.' : sinopsis;
      d.poster = _posterC.text.trim();
    }
    katalogVersi.value++;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final edit = widget.drama != null;
    return Scaffold(
      appBar: AppBar(title: Text(edit ? 'Edit Drama' : 'Tambah Drama')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _judulC,
                decoration: const InputDecoration(
                  labelText: 'Judul',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Judul wajib diisi' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _negara,
                decoration: const InputDecoration(
                  labelText: 'Negara',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Drakor', child: Text('Drakor')),
                  DropdownMenuItem(value: 'Dracin', child: Text('Dracin')),
                ],
                onChanged: (v) => setState(() => _negara = v ?? _negara),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _genre,
                decoration: const InputDecoration(
                  labelText: 'Genre',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final g in _opsiGenre)
                    DropdownMenuItem(value: g, child: Text(g)),
                ],
                onChanged: (v) => setState(() => _genre = v ?? _genre),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _tahunC,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        labelText: 'Tahun',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) =>
                          int.tryParse(v ?? '') == null ? 'Isi tahun' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _episodeC,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        labelText: 'Episode',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) =>
                          int.tryParse(v ?? '') == null ? 'Isi episode' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _skorC,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Skor (0 - 10)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  final s = double.tryParse(
                    (v ?? '').trim().replaceAll(',', '.'),
                  );
                  if (s == null || s < 0 || s > 10) {
                    return 'Isi skor 0 sampai 10';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _pemeranC,
                decoration: const InputDecoration(
                  labelText: 'Pemeran',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _posterC,
                decoration: const InputDecoration(
                  labelText: 'Poster (opsional)',
                  helperText:
                      'Path asset (assets/posters/nama.jpg) atau link gambar http',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _sinopsisC,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Sinopsis',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _simpan,
                  child: Text(edit ? 'Simpan Perubahan' : 'Tambah Drama'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
