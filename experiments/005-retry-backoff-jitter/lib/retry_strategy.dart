import 'dart:math';

int fixedRetryDelayMs({int delayMs = 1000}) => delayMs;

/// Capped exponential backoff with Full Jitter (AWS Architecture pattern):
/// sleep = random_between(0, min(capMs, baseMs * 2^attempt))
int exponentialBackoffFullJitterMs({
  required int attempt,
  int baseMs = 500,
  int capMs = 16000,
  Random? random,
}) {
  final rng = random ?? Random();
  final exp = baseMs * (1 << attempt.clamp(0, 20));
  final ceiling = min(capMs, exp);
  return rng.nextInt(ceiling + 1);
}
