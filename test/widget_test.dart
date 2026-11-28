import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Aplikasi portofolio berhasil ditampilkan', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(const YusufPortfolioApp());

    expect(find.text('Muhammad Yusuf Andriyanto'), findsNWidgets(2));
    expect(find.text('A Little About Me'), findsOneWidget);
    expect(find.text('Apresiasi (0)'), findsOneWidget);

    // Gulir halaman sampai tombol Apresiasi terlihat.
    await tester.ensureVisible(find.text('Apresiasi (0)'));
    await tester.pumpAndSettle();

    // Klik tombol Apresiasi.
    await tester.tap(find.text('Apresiasi (0)'));
    await tester.pumpAndSettle();

    // Pastikan jumlah apresiasi bertambah.
    expect(find.text('Apresiasi (1)'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });
}
