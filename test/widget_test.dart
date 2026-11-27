import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gridline_98/main.dart';

void main() {
  testWidgets('desktop layout shows the driver database', (tester) async {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const F1App(photoCatalog: EmptyPhotoCatalog()));
    await tester.pumpAndSettle();

    expect(find.text('Meet the drivers'), findsOneWidget);
    expect(find.text('23 DRIVERS'), findsNWidgets(2));
    expect(find.text('Mika Häkkinen'), findsWidgets);
  });

  testWidgets('mobile list opens a driver profile', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const F1App(photoCatalog: EmptyPhotoCatalog()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mika Häkkinen').first);
    await tester.pumpAndSettle();

    expect(find.text('DRIVER PROFILE'), findsOneWidget);
    expect(find.text('ABOUT'), findsOneWidget);
    expect(find.text('1998 SEASON'), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
  });

  testWidgets('search filters the mobile driver list', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const F1App(photoCatalog: EmptyPhotoCatalog()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Ferrari');
    await tester.pumpAndSettle();

    expect(find.text('Michael Schumacher'), findsOneWidget);
    expect(find.text('Eddie Irvine'), findsOneWidget);
    expect(find.text('Mika Häkkinen'), findsNothing);
  });

  testWidgets('theme toggle follows the user between list and profile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const F1App(photoCatalog: EmptyPhotoCatalog()));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
    await tester.tap(find.byTooltip('Switch to light mode'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Switch to dark mode'), findsOneWidget);

    await tester.tap(find.text('Mika Häkkinen').first);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Switch to dark mode'), findsOneWidget);

    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
  });
}
