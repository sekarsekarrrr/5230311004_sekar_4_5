import 'package:flutter/material.dart';

void main() => runApp(const PadelApp());

class PadelApp extends StatelessWidget {
  const PadelApp({super.key});

  // Premium cream palette
  static const _creamBg = Color(0xFFF7F2EA);
  static const _card = Color(0xFFFBF7F0);
  static const _ink = Color(0xFF1F2430);
  static const _muted = Color(0xFF6B7280);
  static const _navy = Color(0xFF2B2441);
  static const _accent = Color(0xFFFF7A6A);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: _creamBg,
      colorScheme: ColorScheme.fromSeed(seedColor: _navy).copyWith(
        primary: _navy,
        secondary: _accent,
        surface: _card,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(fontWeight: FontWeight.w800),
        titleLarge: TextStyle(fontWeight: FontWeight.w800),
        titleMedium: TextStyle(fontWeight: FontWeight.w700),
        bodyLarge: TextStyle(height: 1.25),
        bodyMedium: TextStyle(height: 1.25),
      ).apply(
        bodyColor: _ink,
        displayColor: _ink,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Padel Booking',
      theme: theme,
      home: const PadelHome(),
    );
  }
}

class PadelCourt {
  final String id;
  final String name;
  final String location;
  final int pricePerHour; // rupiah
  final double rating;
  final int reviews;
  final String imageCourt; // big banner image
  final String imageBall; // small logo/ball/padel image
  final List<String> facilities;
  final String description;

  const PadelCourt({
    required this.id,
    required this.name,
    required this.location,
    required this.pricePerHour,
    required this.rating,
    required this.reviews,
    required this.imageCourt,
    required this.imageBall,
    required this.facilities,
    required this.description,
  });
}

class PadelHome extends StatefulWidget {
  const PadelHome({super.key});

  @override
  State<PadelHome> createState() => _PadelHomeState();
}

class _PadelHomeState extends State<PadelHome> {
  // Gambar padel yang “aman” (bukan 404) — dari Wikimedia (direct upload url).
  static const _ballImg =
      'https://upload.wikimedia.org/wikipedia/commons/7/7d/Padel_rackets_and_balls.jpg';

  final List<PadelCourt> courts = const [
    PadelCourt(
      id: 'prime',
      name: 'Padel Arena Prime',
      location: 'Jakarta Selatan',
      pricePerHour: 200000,
      rating: 4.8,
      reviews: 312,
      imageCourt:
          'https://upload.wikimedia.org/wikipedia/commons/8/8c/Club_Kingswood_Padel.jpg',
      imageBall: _ballImg,
      facilities: ['Indoor', 'AC', 'Shower', 'Parking', 'Coach', 'Cafe'],
      description:
          'Lapangan premium dengan permukaan nyaman, pencahayaan bagus, dan fasilitas lengkap untuk latihan maupun sparring.',
    ),
    PadelCourt(
      id: 'garden',
      name: 'Green Padel Garden',
      location: 'Bandung',
      pricePerHour: 150000,
      rating: 4.6,
      reviews: 187,
      imageCourt:
          'https://upload.wikimedia.org/wikipedia/commons/7/7b/Bik%C3%A1s_Park%2C_P%C3%A1del-Spielfeld%2C_2021_Kelenf%C3%B6ld.jpg',
      imageBall: _ballImg,
      facilities: ['Outdoor', 'Parking', 'Toilet', 'Racket Rent', 'Drinks'],
      description:
          'Nuansa outdoor yang sejuk. Cocok untuk main santai bareng teman, tersedia sewa raket dan minuman.',
    ),
    PadelCourt(
      id: 'sky',
      name: 'Sky Padel Studio',
      location: 'Surabaya',
      pricePerHour: 180000,
      rating: 4.7,
      reviews: 221,
      imageCourt:
          'https://upload.wikimedia.org/wikipedia/commons/1/13/Bagartorp_Padelbana_1000_Solnabilder.jpg',
      imageBall: _ballImg,
      facilities: ['Indoor', 'AC', 'Shower', 'Parking', 'Pro Shop'],
      description:
          'Studio indoor dengan vibe modern. Cocok untuk latihan teknik dan private coaching.',
    ),
  ];

  bool mostRelevant = true;
  final Set<String> favorites = {};

  @override
  Widget build(BuildContext context) {
    final sorted = [...courts];
    if (mostRelevant) {
      sorted.sort((a, b) => (b.rating.compareTo(a.rating)));
    } else {
      sorted.sort((a, b) => (b.reviews.compareTo(a.reviews)));
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFEDE7F2),
        elevation: 0,
        title: const Text('Padel Courts'),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Premium Booking',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 6),
            Text(
              '${courts.length} Court Available',
              style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14),
            ),
            const SizedBox(height: 14),

            // Toggle like contoh (Most Relevant / Most Recent)
            _Segmented(
              left: 'Most Relevant',
              right: 'Most Recent',
              leftSelected: mostRelevant,
              onChanged: (v) => setState(() => mostRelevant = v),
            ),

            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                itemCount: sorted.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, i) {
                  final c = sorted[i];
                  final fav = favorites.contains(c.id);
                  return _CourtCard(
                    court: c,
                    favorite: fav,
                    onFavToggle: () {
                      setState(() {
                        if (fav) {
                          favorites.remove(c.id);
                        } else {
                          favorites.add(c.id);
                        }
                      });
                    },
                    onTap: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => PadelDetailPage(
                            court: c,
                            isFavorite: fav,
                            onToggleFavorite: () {
                              setState(() {
                                if (favorites.contains(c.id)) {
                                  favorites.remove(c.id);
                                } else {
                                  favorites.add(c.id);
                                }
                              });
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Segmented extends StatelessWidget {
  final String left;
  final String right;
  final bool leftSelected;
  final ValueChanged<bool> onChanged;

  const _Segmented({
    required this.left,
    required this.right,
    required this.leftSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF2B2441);
    final bg = const Color(0xFFFBF7F0);

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegButton(
              text: left,
              selected: leftSelected,
              onTap: () => onChanged(true),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _SegButton(
              text: right,
              selected: !leftSelected,
              onTap: () => onChanged(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegButton extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _SegButton({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF2B2441);
    final bg = const Color(0xFFFBF7F0);

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? navy : bg,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF6B7280),
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _CourtCard extends StatelessWidget {
  final PadelCourt court;
  final bool favorite;
  final VoidCallback onTap;
  final VoidCallback onFavToggle;

  const _CourtCard({
    required this.court,
    required this.favorite,
    required this.onTap,
    required this.onFavToggle,
  });

  String _rupiah(int v) {
    final s = v.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final idxFromEnd = s.length - i;
      buf.write(s[i]);
      if (idxFromEnd > 1 && idxFromEnd % 3 == 1) buf.write('.');
    }
    return 'Rp $buf';
  }

  @override
  Widget build(BuildContext context) {
    const card = Color(0xFFFBF7F0);

    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: card,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              blurRadius: 18,
              offset: Offset(0, 10),
              color: Color(0x14000000),
            )
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            // banner image
            SizedBox(
              height: 170,
              width: double.infinity,
              child: Image.network(
                court.imageCourt,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFEDE7F2),
                  alignment: Alignment.center,
                  child: const Text('Image unavailable'),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // small logo (ball/padel)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      width: 46,
                      height: 46,
                      child: Image.network(
                        court.imageBall,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFFEDE7F2),
                          alignment: Alignment.center,
                          child: const Icon(Icons.sports_tennis),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          court.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          court.location,
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _rupiah(court.pricePerHour),
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF2B2441),
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        borderRadius: BorderRadius.circular(999),
                        onTap: onFavToggle,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Icon(
                            favorite ? Icons.favorite : Icons.favorite_border,
                            color: favorite
                                ? const Color(0xFFFF7A6A)
                                : const Color(0xFF6B7280),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star, color: Color(0xFFFFC107), size: 18),
                  const SizedBox(width: 6),
                  Text(
                    '${court.rating.toStringAsFixed(1)}',
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '(${court.reviews} reviews)',
                    style: const TextStyle(color: Color(0xFF6B7280)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PadelDetailPage extends StatefulWidget {
  final PadelCourt court;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const PadelDetailPage({
    super.key,
    required this.court,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  State<PadelDetailPage> createState() => _PadelDetailPageState();
}

class _PadelDetailPageState extends State<PadelDetailPage> {
  int hours = 1;

  String _rupiah(int v) {
    final s = v.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final idxFromEnd = s.length - i;
      buf.write(s[i]);
      if (idxFromEnd > 1 && idxFromEnd % 3 == 1) buf.write('.');
    }
    return 'Rp $buf';
  }

  @override
  Widget build(BuildContext context) {
    const cream = Color(0xFFF7F2EA);
    const card = Color(0xFFFBF7F0);
    const navy = Color(0xFF2B2441);
    const accent = Color(0xFFFF7A6A);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: cream,
        appBar: AppBar(
          backgroundColor: cream,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            IconButton(
              onPressed: () {
                widget.onToggleFavorite();
                setState(() {});
              },
              icon: Icon(
                widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: widget.isFavorite ? accent : navy,
              ),
            ),
            const SizedBox(width: 6),
          ],
        ),
        body: Column(
          children: [
            // header logo + title
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: SizedBox(
                width: 64,
                height: 64,
                child: Image.network(
                  widget.court.imageBall,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: const Color(0xFFEDE7F2),
                    alignment: Alignment.center,
                    child: const Icon(Icons.sports_tennis, size: 28),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.court.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 6),
            Text(
              '${widget.court.location} • ${_rupiah(widget.court.pricePerHour)}/jam',
              style: const TextStyle(
                color: Color(0xFF6B7280),
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 16),

            // tab pill
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const TabBar(
                indicator: BoxDecoration(
                  color: navy,
                  borderRadius: BorderRadius.all(Radius.circular(14)),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: Color(0xFF6B7280),
                labelStyle: TextStyle(fontWeight: FontWeight.w800),
                tabs: [
                  Tab(text: 'Description'),
                  Tab(text: 'Company'),
                  Tab(text: 'Reviews'),
                ],
              ),
            ),

            const SizedBox(height: 14),

            Expanded(
              child: TabBarView(
                children: [
                  _DescriptionTab(court: widget.court),
                  _FacilitiesTab(court: widget.court),
                  _ReviewsTab(court: widget.court),
                ],
              ),
            ),

            // bottom actions (like contoh)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              child: Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 12,
                          offset: Offset(0, 8),
                          color: Color(0x12000000),
                        )
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.favorite_border, color: navy),
                      onPressed: () {
                        widget.onToggleFavorite();
                        setState(() {});
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 0,
                        ),
                        onPressed: _openBookingPopup,
                        child: const Text(
                          'Book court',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void _openBookingPopup() {
    const navy = Color(0xFF2B2441);
    const card = Color(0xFFFBF7F0);
    const accent = Color(0xFFFF7A6A);

    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          backgroundColor: card,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Icon(Icons.verified, color: navy),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Booking Confirmation',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    )
                  ],
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.court.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.court.location,
                    style: const TextStyle(color: Color(0xFF6B7280)),
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F2EA),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.schedule, color: navy),
                      const SizedBox(width: 10),
                      const Text(
                        'Duration',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => setState(() {
                          if (hours > 1) hours--;
                        }),
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text(
                        '$hours h',
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      IconButton(
                        onPressed: () => setState(() => hours++),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 14,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _rupiah(widget.court.pricePerHour * hours),
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Booking berhasil (demo).'),
                        ),
                      );
                    },
                    child: const Text(
                      'Confirm Booking',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DescriptionTab extends StatelessWidget {
  final PadelCourt court;
  const _DescriptionTab({required this.court});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              court.imageCourt,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFFEDE7F2),
                alignment: Alignment.center,
                child: const Text('Image unavailable'),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'About this court',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Text(
          court.description,
          style: const TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _FacilitiesTab extends StatelessWidget {
  final PadelCourt court;
  const _FacilitiesTab({required this.court});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
      children: [
        const Text(
          'Facilities',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: court.facilities.map((f) => _Chip(text: f)).toList(),
        ),
      ],
    );
  }
}

class _ReviewsTab extends StatelessWidget {
  final PadelCourt court;
  const _ReviewsTab({required this.court});

  @override
  Widget build(BuildContext context) {
    // demo reviews
    final reviews = [
      ('Andi', 'Lapangan bersih, lighting mantap. Recommended!', 5),
      ('Rani', 'Staf ramah, booking cepat. Worth it.', 5),
      ('Dimas', 'Overall bagus, parkir cukup.', 4),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
      children: [
        Row(
          children: [
            const Icon(Icons.star, color: Color(0xFFFFC107)),
            const SizedBox(width: 6),
            Text(
              '${court.rating.toStringAsFixed(1)}',
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
            ),
            const SizedBox(width: 8),
            Text(
              '(${court.reviews} reviews)',
              style: const TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...reviews.map((r) => _ReviewTile(name: r.$1, text: r.$2, stars: r.$3)),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  const _Chip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFBF7F0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1A000000)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  final String name;
  final String text;
  final int stars;

  const _ReviewTile({
    required this.name,
    required this.text,
    required this.stars,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFBF7F0),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x1A000000)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFEDE7F2),
                child: Text(name.characters.first.toUpperCase()),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    i < stars ? Icons.star : Icons.star_border,
                    size: 18,
                    color: const Color(0xFFFFC107),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            text,
            style: const TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}