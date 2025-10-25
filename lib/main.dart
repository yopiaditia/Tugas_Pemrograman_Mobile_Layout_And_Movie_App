import 'package:flutter/material.dart';

void main() => runApp(const MovieApp());

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Movie',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.black),
      ),
      home: const MovieHome(),
    );
  }
}

class MovieHome extends StatefulWidget {
  const MovieHome({super.key});

  @override
  State<MovieHome> createState() => _MovieHomeState();
}

class _MovieHomeState extends State<MovieHome> {
  int _navIndex = 0;

  //  Now Playing (Naruto & Upin Ipin)
  final _nowPlaying = [
    {
      'title': 'Naruto: The Last',
      'genre': 'Action / Adventure',
      'year': '2014',
      'desc':
      'Ketika bulan mulai mendekati bumi, Naruto berjuang melindungi Hinata dan dunia ninja dari kehancuran yang disebabkan oleh Toneri Otsutsuki.',
      'img': 'assets/images/naruto.jpg',
    },
    {
      'title': 'Upin & Ipin: Keris Siamang Tunggal)',
      'genre': 'Animation / Family',
      'year': '2019',
      'desc':
      'Upin dan Ipin tanpa sengaja menemukan keris ajaib yang membawa mereka ke dunia kerajaan misterius untuk menyelamatkan dunia dari kekacauan.',
      'img': 'assets/images/upinipin.jpg',
    },
  ];

  // Trending (Anime populer)
  final _trending = [
    {
      'title': 'Doraemon: Nobita\'s New Dinosaur',
      'img': 'assets/images/doraemon.jpg'
    },
    {'title': 'Naruto Shippuden: Bonds', 'img': 'assets/images/naruto2.jpg'},
    {'title': 'Upin Ipin: Jeng Jeng Jeng!', 'img': 'assets/images/upin2.jpg'},
  ];

  // Popular (Favorit semua umur)
  final _popular = [
    {
      'title': 'Naruto Shippuden The Movie',
      'img': 'assets/images/naruto3.jpg'
    },
    {'title': 'Jumbo', 'img': 'assets/images/jumbo.jpg'},
    {'title': 'Doraemon: Stand by Me', 'img': 'assets/images/doraemon2.jpg'},
  ];

  // Top Rated (yang paling disukai)
  final _topRated = [
    {
      'title': 'Doraemon: The Movie 2024',
      'img': 'assets/images/doraemon3.jpg'
    },
    {'title': 'Naruto: Road to Ninja', 'img': 'assets/images/naruto4.jpg'},
    {'title': 'Upin Ipin: The Adventure', 'img': 'assets/images/upin3.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildNowPlaying()),
          _buildCategory("Trending", _trending),
          _buildCategory("Popular", _popular),
          _buildCategory("Top Rated", _topRated),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.movie_filter), label: "Genre"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
        ],
      ),
    );
  }

  Widget _buildNowPlaying() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            "Now Playing",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 500,
          child: PageView(
            controller: PageController(viewportFraction: 0.9),
            children: List.generate(_nowPlaying.length, (index) {
              final film = _nowPlaying[index];
              return _MovieCard(
                title: film['title']!,
                year: film['year']!,
                genre: film['genre']!,
                desc: film['desc']!,
                image: film['img']!,
              );
            }),
          ),
        ),
      ],
    );
  }

  SliverToBoxAdapter _buildCategory(String title, List<Map<String, String>> movies) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader(title),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: movies.length,
                itemBuilder: (_, i) => Container(
                  width: 130,
                  margin: EdgeInsets.only(left: i == 0 ? 16 : 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage(movies[i]['img']!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          const Text("More", style: TextStyle(color: Colors.redAccent)),
        ],
      ),
    );
  }
}

class _MovieCard extends StatelessWidget {
  final String title, year, genre, desc, image;
  const _MovieCard({
    required this.title,
    required this.year,
    required this.genre,
    required this.desc,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withOpacity(0.85)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                Text("$year - $genre",
                    style: const TextStyle(color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 8),
                Text(desc,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
