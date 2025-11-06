import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/shared/shimmer/prayer_time_shimmer.dart';
import 'package:mq_apps/application/prayer/prayer_bloc/prayer_bloc.dart';
import 'package:mq_apps/domain/core/service/location_service.dart';
import 'package:mq_apps/infrastructure/entities/prayer/prayer.dart';

// --- STYLE ---
final _kCityTextStyle = TextStyle(
  color: Colors.white.withOpacity(0.9),
  fontSize: 18.sp,
  fontWeight: FontWeight.bold,
);
final _kCountdownTextStyle = TextStyle(
  color: Colors.white,
  fontSize: 28.sp,
  fontWeight: FontWeight.bold,
);
final _kPrayerItemStyle = TextStyle(
  color: Colors.white.withOpacity(0.5),
  fontSize: 14.sp,
  fontWeight: FontWeight.normal,
);
final _kPrayerItemActiveStyle = TextStyle(
  color: const Color(0xFFFFD700),
  fontSize: 14.sp,
  fontWeight: FontWeight.bold,
);

class PrayerTimeCard extends StatefulWidget {
  const PrayerTimeCard({super.key});

  @override
  State<PrayerTimeCard> createState() => _PrayerTimeCardState();
}

class _PrayerTimeCardState extends State<PrayerTimeCard>
    with AutomaticKeepAliveClientMixin {
  final ValueNotifier<String> _currentCity = ValueNotifier("Fetching...");
  bool _isFetched = false;
  bool _isImagePrecached = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _initFetch();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isImagePrecached) {
      precacheImage(
        const AssetImage('assets/images/img_prayer_time_bg.webp'),
        context,
      );
      _isImagePrecached = true;
    }
  }

  Future<void> _initFetch() async {
    if (_isFetched) return;
    _isFetched = true;

    try {
      final loc = await LocationService.getCurrentLocation();
      if (!mounted) return;
      _currentCity.value = loc.city;
      context.read<PrayerBloc>().add(
            PrayerEvent.getPrayers(lat: loc.lat, lon: loc.lon),
          );
    } catch (_) {
      if (!mounted) return;
      _currentCity.value = "Unknown Location";
      context.read<PrayerBloc>().add(
            const PrayerEvent.getPrayers(lat: 0.0, lon: 0.0),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocBuilder<PrayerBloc, PrayerState>(
      buildWhen: (p, c) => p.runtimeType != c.runtimeType,
      builder: (context, state) {
        Widget content = const PrayerTimeShimmer();

        state.when(
          initial: () => content = const PrayerTimeShimmer(),
          loadInProgress: () => content = const PrayerTimeShimmer(),
          loadFailure: (failure) {
            content = Center(
              child: Text(
                failure.message ?? 'Failed to load prayer times',
                style: const TextStyle(color: Colors.redAccent),
              ),
            );
          },
          loadSuccess: (prayer) {
            if (prayer == null || prayer.data == null) {
              content = const Center(
                child: Text(
                  'No prayer data available',
                  style: TextStyle(color: Colors.white70),
                ),
              );
            } else {
              content = Column(
                children: [
                  _TopSection(
                    cityNotifier: _currentCity,
                    countdown: prayer.data?.countdownNextPrayer ?? '-',
                  ),
                  _BottomSection(prayer: prayer),
                ],
              );
            }
          },
        );

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
          ),
          clipBehavior: Clip.antiAlias,
          child: RepaintBoundary(child: content),
        );
      },
    );
  }
}

class _TopSection extends StatelessWidget {
  final ValueNotifier<String> cityNotifier;
  final String countdown;

  const _TopSection({
    required this.cityNotifier,
    required this.countdown,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120.h,
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/img_prayer_time_bg.webp'),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder<String>(
            valueListenable: cityNotifier,
            builder: (context, city, _) {
              return Text(city, style: _kCityTextStyle);
            },
          ),
          SizedBox(height: 6.h),
          Text(countdown, style: _kCountdownTextStyle),
        ],
      ),
    );
  }
}

class _BottomSection extends StatelessWidget {
  final Prayer prayer;
  const _BottomSection({required this.prayer});

  bool _isNow(String? prayerTime, TimeOfDay now) {
    if (prayerTime == null) return false;
    final parts = prayerTime.split(':');
    if (parts.length != 2) return false;

    final hour = int.tryParse(parts[0]) ?? 0;
    final minute = int.tryParse(parts[1]) ?? 0;
    return now.hour == hour && now.minute >= minute;
  }

  @override
  Widget build(BuildContext context) {
    final now = TimeOfDay.now();
    final t = prayer.data;

    final items = [
      ('Fajr', Icons.wb_cloudy_outlined, t?.fajr),
      ('Dhuhr', Icons.wb_sunny_outlined, t?.dhuhr),
      ('Asr', Icons.cloud_outlined, t?.asr),
      ('Maghrib', Icons.cloud_outlined, t?.maghrib),
      ('Isha', Icons.nightlight_round_outlined, t?.isha),
    ];

    return Container(
      color: const Color(0xFF1C1C1E),
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: items
            .map((e) => _PrayerItem(
                  name: e.$1,
                  icon: e.$2,
                  time: e.$3,
                  active: _isNow(e.$3, now),
                ))
            .toList(),
      ),
    );
  }
}

class _PrayerItem extends StatelessWidget {
  final String name;
  final IconData icon;
  final String? time;
  final bool active;

  const _PrayerItem({
    required this.name,
    required this.icon,
    required this.time,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    final style = active ? _kPrayerItemActiveStyle : _kPrayerItemStyle;
    final color =
        active ? const Color(0xFFFFD700) : Colors.white.withOpacity(0.5);

    return Column(
      children: [
        Text(name, style: style),
        SizedBox(height: 12.h),
        Icon(
          icon,
          color: color,
          size: 24.sp,
        ),
        SizedBox(height: 8.h),
        Text(time ?? '--:--', style: style),
      ],
    );
  }
}
