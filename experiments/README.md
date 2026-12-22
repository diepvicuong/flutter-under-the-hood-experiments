# Experiment Standard Template

Each experiment lives in `experiments/<NNN>-<kebab-case-topic>/` and must contain:

1. `pubspec.yaml` — Minimal Flutter or Dart package config.
2. `lib/` — Minimal reproducible example isolating one concept (before/after or unexpected behavior vs fix).
3. `test/` — Automated widget or unit tests proving the exact claim made in the LinkedIn post.
4. `README.md` — Short explanation including:
   - **Flutter & Dart SDK versions** tested
   - **Hypothesis / Unexpected behavior**
   - **How to run** (`flutter analyze && flutter test`)
