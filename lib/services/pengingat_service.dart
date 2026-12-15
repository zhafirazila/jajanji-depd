import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import '../models/pengingat.dart';

abstract interface class PengingatService {
  Future<void> jadwalkan(Pengingat data);
  Future<void> batalkan();
}

class IzinPengingatException implements Exception {
  const IzinPengingatException(this.pesan);
  final String pesan;
}

// Shared instance: notification responses must be registered at app startup.
@pragma('vm:entry-point')
void responsPengingatLatar(NotificationResponse response) {
  // Nanti Saja is dismissed by the native action; keep the daily schedule.
}

class AndroidPengingatService implements PengingatService {
  factory AndroidPengingatService() => instance;
  AndroidPengingatService._();
  static final instance = AndroidPengingatService._();
  final permintaanCatat = ValueNotifier<bool>(false);

  void _respons(NotificationResponse? response) {
    if (response?.payload == 'catat_pengeluaran' &&
        response?.actionId != 'nanti_saja') {
      permintaanCatat.value = true;
    }
  }

  Future<void> mulai() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    await _inisialisasi();
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp == true) {
      _respons(launch?.notificationResponse);
    }
  }

  final _plugin = FlutterLocalNotificationsPlugin();
  static const _id = 200;
  bool _siap = false;

  Future<void> _inisialisasi() async {
    if (_siap) return;
    tzdata.initializeTimeZones();
    await _plugin.initialize(
        const InitializationSettings(
          android: AndroidInitializationSettings('ic_notification_jajanji'),
        ),
        onDidReceiveNotificationResponse: _respons,
        onDidReceiveBackgroundNotificationResponse: responsPengingatLatar);
    _siap = true;
  }

  @override
  Future<void> jadwalkan(Pengingat data) async {
    await _inisialisasi();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) {
      throw const IzinPengingatException(
          'Pengingat tersedia pada perangkat Android.');
    }
    final notifikasi = await android.requestNotificationsPermission();
    if (notifikasi == false ||
        await android.areNotificationsEnabled() == false) {
      throw const IzinPengingatException(
          'Izinkan notifikasi Jajanji di pengaturan HP.');
    }
    if (await android.canScheduleExactNotifications() != true) {
      final izin = await android.requestExactAlarmsPermission();
      if (izin != true &&
          await android.canScheduleExactNotifications() != true) {
        throw const IzinPengingatException(
            'Izinkan Alarm dan pengingat untuk Jajanji, lalu aktifkan kembali.');
      }
    }
    final zona = tz.getLocation(await FlutterTimezone.getLocalTimezone());
    final now = tz.TZDateTime.now(zona);
    var berikutnya =
        tz.TZDateTime(zona, now.year, now.month, now.day, data.jam, data.menit);
    if (!berikutnya.isAfter(now)) {
      berikutnya = tz.TZDateTime(
          zona, now.year, now.month, now.day + 1, data.jam, data.menit);
    }
    // ID yang sama menggantikan jadwal sebelumnya.
    await _plugin.zonedSchedule(
      _id,
      'Sudah ada pengeluaran hari ini?',
      'Kalau ada, catat sekarang ya. Biar nggak lupa.',
      berikutnya,
      const NotificationDetails(
          android: AndroidNotificationDetails(
        'pengingat_harian',
        'Pengingat harian',
        channelDescription: 'Pengingat untuk mencatat pengeluaran setiap hari',
        importance: Importance.high,
        priority: Priority.high,
        icon: 'ic_notification_jajanji',
        actions: <AndroidNotificationAction>[
          AndroidNotificationAction('catat_sekarang', 'Catat Sekarang',
              showsUserInterface: true, cancelNotification: true),
          AndroidNotificationAction('nanti_saja', 'Nanti Saja',
              showsUserInterface: false, cancelNotification: true),
        ],
      )),
      payload: 'catat_pengeluaran',
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  @override
  Future<void> batalkan() async {
    await _inisialisasi();
    await _plugin.cancel(_id);
  }
}
