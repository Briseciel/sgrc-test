import 'package:flutter_test/flutter_test.dart';
import 'package:koperasi_samdek/main.dart';

void main() {
  testWidgets('Menampilkan halaman awal dan berpindah tab', (tester) async {
    await tester.pumpWidget(const KoperasiSamdekApp());

    expect(
      find.text('Ini adalah Halaman Beranda\nKoperasi Samber Gledek Running Club'),
      findsOneWidget,
    );

    await tester.tap(find.text('Simpanan'));
    await tester.pumpAndSettle();

    expect(find.text('Ini adalah Halaman Simpanan Anggota'), findsOneWidget);
  });
}
