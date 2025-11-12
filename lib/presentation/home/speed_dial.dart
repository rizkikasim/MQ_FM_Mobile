import 'package:flutter/material.dart';

class SpeedDialSection extends StatelessWidget {
  const SpeedDialSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        );

    return Transform.translate(
      offset: const Offset(0, -12), // header sedikit naik
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28, // 🔥 lebih besar dari sebelumnya (20 → 28)
                  backgroundImage: const AssetImage(
                    'assets/images/img_mosque_onboarding.png',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'KHUSUS BUAT KAMU',
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.grey[400],
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Khalif',
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.chevron_right, color: Colors.white),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),

          // 🔹 jarak antar header dan grid
          const SizedBox(height: 24),

          // 🔹 Grid persegi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _speedDialItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12.0,
                mainAxisSpacing: 12.0,
                childAspectRatio: 1, // persegi
              ),
              itemBuilder: (context, index) {
                final item = _speedDialItems[index];
                return _SpeedDialItem(
                  imagePath: item.imagePath,
                  title: item.title,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SpeedDialItem extends StatelessWidget {
  final String imagePath;
  final String title;

  const _SpeedDialItem({
    Key? key,
    required this.imagePath,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(imagePath, fit: BoxFit.cover),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpeedDialData {
  final String imagePath;
  final String title;
  const _SpeedDialData({
    required this.imagePath,
    required this.title,
  });
}

final List<_SpeedDialData> _speedDialItems = [
  _SpeedDialData(
      imagePath: 'assets/images/img_mosque_onboarding.png',
      title: 'Happier Than...'),
  _SpeedDialData(
      imagePath: 'assets/images/img_mosque_onboarding.png',
      title: 'Lilin Lilin Kecil'),
  _SpeedDialData(
      imagePath: 'assets/images/img_mosque_onboarding.png',
      title: 'Eren vs Armor...'),
  _SpeedDialData(
      imagePath: 'assets/images/img_mosque_onboarding.png',
      title: 'Madame Lulu'),
  _SpeedDialData(
      imagePath: 'assets/images/img_mosque_onboarding.png',
      title: 'Farewell'),
  _SpeedDialData(
      imagePath: 'assets/images/img_mosque_onboarding.png',
      title: 'Nosstress'),
  _SpeedDialData(
      imagePath: 'assets/images/img_mosque_onboarding.png',
      title: 'Heart Afire'),
  _SpeedDialData(
      imagePath: 'assets/images/img_mosque_onboarding.png',
      title: '03. Astro - Ast...'),
  _SpeedDialData(
      imagePath: 'assets/images/img_mosque_onboarding.png',
      title: 'Take A Slice'),
];
