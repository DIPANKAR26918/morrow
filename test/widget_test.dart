import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morrow/app/morrow_app.dart';

void main() {
  testWidgets('MORROW opens on the literary home screen', (tester) async {
    await tester.view.setPhysicalSize(const Size(430, 932));
    await tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MorrowApp());
    await tester.pump();

    expect(find.text('morrow'), findsOneWidget);
    expect(find.text('A HOME FOR WHAT YOU CREATE'), findsOneWidget);
    expect(find.text('Every voice has\nits own weather.'), findsOneWidget);
    expect(find.text('The first page is still blank.'), findsOneWidget);
  });

  testWidgets('Explore filters the creative forms locally', (tester) async {
    await tester.view.setPhysicalSize(const Size(430, 932));
    await tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MorrowApp());
    await tester.pump();

    await tester.tap(find.text('Explore').last);
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'poet');
    await tester.pumpAndSettle();

    expect(find.text('No creative forms match "poet".'), findsNothing);
  });

  testWidgets('Create opens a poetry editor', (tester) async {
    await tester.view.setPhysicalSize(const Size(430, 932));
    await tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MorrowApp());
    await tester.pump();

    await tester.tap(find.text('Create').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Poetry').last);
    await tester.pumpAndSettle();

    expect(find.text('A new poem'), findsOneWidget);
    expect(find.text('BACK TO FORMATS'), findsOneWidget);
  });
}
