import 'dart:math';

import 'package:test/test.dart';

import 'package:retry_backoff_jitter_experiment/retry_strategy.dart';

void main() {
  test('Fixed retry causes 100% collision across 100 clients', () {
    final uniqueBuckets = List.generate(
      100,
      (_) => fixedRetryDelayMs(delayMs: 1000),
    ).toSet();

    // Every single client retries at the exact same 1000ms mark.
    expect(uniqueBuckets.length, equals(1));
  });

  test('Capped exponential backoff with full jitter respects cap and spreads retries', () {
    final rng = Random(42);
    final delays = List.generate(
      100,
      (_) => exponentialBackoffFullJitterMs(
        attempt: 3,
        baseMs: 500,
        capMs: 16000,
        random: rng,
      ),
    );

    expect(delays.every((d) => d >= 0 && d <= 16000), isTrue);
    // Spread across many distinct millisecond timestamps instead of 1 spike.
    expect(delays.toSet().length, greaterThan(80));
  });
}
