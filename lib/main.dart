import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosFinder Mini',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const KosFinderPage(),
    );
  }
}

class Kos {
  const Kos({
    required this.id,
    required this.name,
    required this.location,
    required this.pricePerMonth,
  });

  final String id;
  final String name;
  final String location;
  final int pricePerMonth;
}

class KosFinderPage extends StatefulWidget {
  const KosFinderPage({super.key});

  @override
  State<KosFinderPage> createState() => _KosFinderPageState();
}

class _KosFinderPageState extends State<KosFinderPage> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favoriteIds = {};
  String _searchQuery = '';

  static const List<Kos> kosList = [
    Kos(
      id: 'melati',
      name: 'Kos Melati',
      location: 'Jl. Melati No. 10, Singaraja',
      pricePerMonth: 850000,
    ),
    Kos(
      id: 'mawar',
      name: 'Kos Mawar',
      location: 'Jl. Mawar No. 24, Banyuning',
      pricePerMonth: 950000,
    ),
    Kos(
      id: 'anggrek',
      name: 'Kos Anggrek',
      location: 'Jl. Anggrek No. 8, Astina',
      pricePerMonth: 1100000,
    ),
    Kos(
      id: 'dahlia',
      name: 'Kos Dahlia',
      location: 'Jl. Dahlia No. 15, Sukasada',
      pricePerMonth: 1200000,
    ),
    Kos(
      id: 'cemara',
      name: 'Kos Cemara',
      location: 'Jl. Cemara No. 5, Lovina',
      pricePerMonth: 750000,
    ),
    Kos(
      id: 'kenanga',
      name: 'Kos Kenanga',
      location: 'Jl. Kenanga No. 18, Kaliuntu',
      pricePerMonth: 1000000,
    ),
  ];

  List<Kos> get _filteredKos {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return kosList;
    }

    return kosList
        .where((kos) => kos.name.toLowerCase().contains(query))
        .toList();
  }

  void _updateSearch(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  void _toggleFavorite(String kosId) {
    setState(() {
      if (_favoriteIds.contains(kosId)) {
        _favoriteIds.remove(kosId);
      } else {
        _favoriteIds.add(kosId);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredKos = _filteredKos;

    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: _updateSearch,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                labelText: 'Cari nama kos',
                hintText: 'Contoh: Kos Melati',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Hapus pencarian',
                        onPressed: () {
                          _searchController.clear();
                          _updateSearch('');
                        },
                        icon: const Icon(Icons.clear),
                      ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: filteredKos.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search_off, size: 48),
                          SizedBox(height: 12),
                          Text(
                            'Kos tidak ditemukan',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: filteredKos.length,
                    itemBuilder: (context, index) {
                      final kos = filteredKos[index];
                      final isFavorite = _favoriteIds.contains(kos.id);

                      return KosCard(
                        kos: kos,
                        isFavorite: isFavorite,
                        onFavoritePressed: () => _toggleFavorite(kos.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class KosCard extends StatelessWidget {
  const KosCard({
    super.key,
    required this.kos,
    required this.isFavorite,
    required this.onFavoritePressed,
  });

  final Kos kos;
  final bool isFavorite;
  final VoidCallback onFavoritePressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    kos.name,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  tooltip: isFavorite
                      ? 'Hapus dari favorit'
                      : 'Tambahkan ke favorit',
                  onPressed: onFavoritePressed,
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                  ),
                  color: isFavorite
                      ? Colors.red
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 18),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    kos.location,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Rp ${_formatPrice(kos.pricePerMonth)} / bulan',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(int price) {
    final digits = price.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      final positionFromRight = digits.length - i;
      buffer.write(digits[i]);
      if (positionFromRight > 1 && positionFromRight % 3 == 1) {
        buffer.write('.');
      }
    }

    return buffer.toString();
  }
}
