import 'package:flutter_test/flutter_test.dart';
import 'package:aifood_app/data/models/user_model.dart';

void main() {
  group('UserModel.fromJson', () {
    test('parses numeric-like values when the API sends them as strings', () {
      final model = UserModel.fromJson({
        'id': '42',
        'name': 'Andi',
        'email': 'andi@example.com',
        'usia': '29',
        'jenis_kelamin': 'Laki-laki',
        'berat_badan': '70.5',
        'tinggi_badan': '172',
        'token': 'sample-token',
      });

      expect(model.id, 42);
      expect(model.age, 29);
      expect(model.weight, 70.5);
      expect(model.height, 172.0);
      expect(model.token, 'sample-token');
    });
  });
}
