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
    required this.name,
    required this.location,
    required this.pricePerMonth,
  });

  final String name;
  final String location;
  final int pricePerMonth;
}

class KosFinderPage extends StatelessWidget {
  const KosFinderPage({super.key});

  static const List<Kos> kosList = [
    Kos(
      name: 'Kos Melati',
      location: 'Jl. Melati No. 10, Singaraja',
      pricePerMonth: 850000,
    ),
    Kos(
      name: 'Kos Mawar',
      location: 'Jl. Mawar No. 24, Banyuning',
      pricePerMonth: 950000,
    ),
    Kos(
      name: 'Kos Anggrek',
      location: 'Jl. Anggrek No. 8, Astina',
      pricePerMonth: 1100000,
    ),
    Kos(
      name: 'Kos Dahlia',
      location: 'Jl. Dahlia No. 15, Sukasada',
      pricePerMonth: 1200000,
    ),
    Kos(
      name: 'Kos Cemara',
      location: 'Jl. Cemara No. 5, Lovina',
      pricePerMonth: 750000,
    ),
    Kos(
      name: 'Kos Kenanga',
      location: 'Jl. Kenanga No. 18, Kaliuntu',
      pricePerMonth: 1000000,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini'), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: kosList.length,
        itemBuilder: (context, index) {
          final kos = kosList[index];
          return KosCard(kos: kos);
        },
      ),
    );
  }
}

class KosCard extends StatelessWidget {
  const KosCard({super.key, required this.kos});

  final Kos kos;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              kos.name,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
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
