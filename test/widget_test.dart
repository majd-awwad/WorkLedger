// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/features/attendance/presentation/quick_attendance_screen.dart';
import 'package:workledger/features/dashboard/presentation/dashboard_screen.dart';
import 'package:workledger/features/finance/presentation/ledger_screen.dart';
import 'package:workledger/main.dart';

void main() {
  testWidgets('App shell builds', (WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: AppRoutes.root,
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: AppRoutes.ledger,
          builder: (context, state) => const LedgerScreen(),
        ),
        GoRoute(
          path: AppRoutes.attendanceQuickAdd,
          builder: (context, state) => const QuickAttendanceScreen(),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(child: WorkLedgerApp(router: router)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Scaffold), findsOneWidget);
  });
}
