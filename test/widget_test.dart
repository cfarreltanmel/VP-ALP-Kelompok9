import 'package:flutter_test/flutter_test.dart';
import 'package:alp_mobile_app/main.dart';

void main() {
  testWidgets('aplikasi menampilkan teks KasihPangan', (tester) async {
    await tester.pumpWidget(const KasihPanganApp());

    expect(find.textContaining('KasihPangan'), findsWidgets);
  });
}