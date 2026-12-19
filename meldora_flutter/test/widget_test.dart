import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meldora/theme/meldora_theme.dart';
import 'package:meldora/widgets/meldora_logo.dart';
import 'package:meldora/widgets/meldora_widgets.dart';
import 'package:meldora_client/meldora_client.dart';

void main() {
  testWidgets('MeldoraLogo renders brand wordmark and subtitle', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MeldoraTheme.light(),
        home: const Scaffold(body: MeldoraLogo()),
      ),
    );
    expect(find.text('MELDORA'), findsOneWidget);
    expect(find.text('COLLECTIVE ACTION'), findsOneWidget);
  });

  testWidgets('MeldoraKpiTile renders metric value and label', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MeldoraTheme.light(),
        home: const Scaffold(
          body: MeldoraKpiTile(
            label: 'Active Rooms',
            value: '4',
            icon: Icons.groups_rounded,
          ),
        ),
      ),
    );
    expect(find.text('4'), findsOneWidget);
    expect(find.text('Active Rooms'), findsOneWidget);
  });

  test('MeldoraFormat maps enums cleanly', () {
    expect(MeldoraFormat.roomCategory(RoomCategory.decisionRoom), 'Decision Room');
    expect(MeldoraFormat.role(OrgRole.administrator), 'Administrator');
    expect(MeldoraFormat.taskStatus(TaskStatus.inProgress), 'In Progress');
    expect(
      MeldoraFormat.decisionStatus(DecisionStatus.revisionRequested),
      'Revision Requested',
    );
  });
}
