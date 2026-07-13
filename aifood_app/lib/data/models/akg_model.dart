class AKGModel {
  final int id;
  final double akgKalori;
  final double akgProtein;
  final double akgLemak;
  final double akgKarbohidrat;
  final String jenisKelamin;
  final int usiaMin;
  final int usiaMax;

  AKGModel({
    required this.id,
    required this.akgKalori,
    required this.akgProtein,
    required this.akgLemak,
    required this.akgKarbohidrat,
    required this.jenisKelamin,
    required this.usiaMin,
    required this.usiaMax,
  });

  factory AKGModel.fromJson(Map<String, dynamic> json) {
    return AKGModel(
      id: _intFromJson(json['id']),
      akgKalori: _doubleFromJson(json['akg_kalori']),
      akgProtein: _doubleFromJson(json['akg_protein']),
      akgLemak: _doubleFromJson(json['akg_lemak']),
      akgKarbohidrat: _doubleFromJson(json['akg_karbohidrat']),
      jenisKelamin: json['jenis_kelamin']?.toString() ?? '',
      usiaMin: _intFromJson(json['usia_min']),
      usiaMax: _intFromJson(json['usia_max']),
    );
  }
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

double _doubleFromJson(dynamic value) {
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}
