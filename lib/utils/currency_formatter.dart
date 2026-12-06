import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  // Harga demo memakai 10% dari estimasi USD ke IDR, bukan harga riil.
  static const double usdToIdrRate = 16000;
  static const double demoPriceScale = 0.1;

  static final _rupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );
  static final _decimal = NumberFormat('0.0', 'id_ID');

  static double fromUsd(num value) => value * usdToIdrRate * demoPriceScale;

  static String rupiah(num value) => _rupiah.format(value);

  static String rating(num value) => _decimal.format(value);

  static String get conversionNote =>
      'Harga demo: 10% dari konversi USD ke IDR, bukan harga riil.';
}
