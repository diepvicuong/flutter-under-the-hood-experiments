# 005 — Why Naive HTTP Retries Break Your Backend

## Hypothesis & Unexpected Behavior
When a backend hiccups, 100 mobile clients using a fixed 1-second retry (`fixedRetryDelayMs`) all hit the server again at the **exact same millisecond** — turning a small blip into a self-inflicted DDoS (Thundering Herd).

## Under the Hood
**Capped Exponential Backoff + Full Jitter** solves this in 4 lines:
1. Double the upper bound on each failed attempt (`base * 2^attempt`).
2. Cap it (`min(cap, ...)`).
3. Pick a random delay in `[0, ceiling]` so clients spread out evenly instead of retrying in synchronized waves.

## How to Run

```bash
dart pub get
dart analyze
dart test
```
