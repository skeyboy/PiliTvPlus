import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv/src/shell_switch.dart';

void main() {
  group('SidebarSwitchDebouncer', () {
    test('sweeping across entries only switches to the last one', () {
      fakeAsync((FakeAsync async) {
        final List<int> switched = <int>[];
        final SidebarSwitchDebouncer debouncer = SidebarSwitchDebouncer(
          onSwitch: switched.add,
          delay: const Duration(milliseconds: 110),
        );

        debouncer.preview(1);
        async.elapse(const Duration(milliseconds: 40));
        debouncer.preview(2);
        async.elapse(const Duration(milliseconds: 40));
        debouncer.preview(3);

        // Nothing has switched while the focus is still moving.
        expect(switched, isEmpty);

        async.elapse(const Duration(milliseconds: 109));
        expect(switched, isEmpty);

        async.elapse(const Duration(milliseconds: 1));
        expect(switched, <int>[3]);
        debouncer.dispose();
      });
    });

    test('resting on one entry still switches once the window elapses', () {
      fakeAsync((FakeAsync async) {
        final List<int> switched = <int>[];
        final SidebarSwitchDebouncer debouncer = SidebarSwitchDebouncer(
          onSwitch: switched.add,
          delay: const Duration(milliseconds: 110),
        );

        debouncer.preview(2);
        async.elapse(const Duration(milliseconds: 50));
        // Repeated focus events for the same entry must not restart the timer.
        debouncer.preview(2);
        async.elapse(const Duration(milliseconds: 60));

        expect(switched, <int>[2]);
        debouncer.dispose();
      });
    });

    test('activate switches immediately and drops the pending preview', () {
      fakeAsync((FakeAsync async) {
        final List<int> switched = <int>[];
        final SidebarSwitchDebouncer debouncer = SidebarSwitchDebouncer(
          onSwitch: switched.add,
          delay: const Duration(milliseconds: 110),
        );

        debouncer.preview(1);
        debouncer.activate(4);
        expect(switched, <int>[4]);

        async.elapse(const Duration(milliseconds: 500));
        expect(switched, <int>[4]);
        debouncer.dispose();
      });
    });

    test('cancel drops a pending preview without switching', () {
      fakeAsync((FakeAsync async) {
        final List<int> switched = <int>[];
        final SidebarSwitchDebouncer debouncer = SidebarSwitchDebouncer(
          onSwitch: switched.add,
          delay: const Duration(milliseconds: 110),
        );

        debouncer.preview(1);
        debouncer.cancel();
        async.elapse(const Duration(milliseconds: 500));

        expect(switched, isEmpty);
        expect(debouncer.pendingIndex, isNull);
        debouncer.dispose();
      });
    });
  });
}
