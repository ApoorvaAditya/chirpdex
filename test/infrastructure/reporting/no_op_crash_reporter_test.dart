import 'package:chirpdex/infrastructure/reporting/no_op_crash_reporter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

void main() {
  test('accepts every call and does nothing', () async {
    const reporter = NoOpCrashReporter();
    await expectLater(
      reporter.recordError(StateError('x'), null, reason: 'test'),
      completes,
    );
    await expectLater(reporter.addBreadcrumb('x'), completes);
    await expectLater(reporter.setUserId(const None()), completes);
  });
}
