# Contributing to Enhanced Jailbreak & Root Detection 🤝

First off, thank you for considering contributing! It's people like you that make this tool great for the Flutter community.

## 🌈 How Can I Contribute?

Search existing issues and pull requests first. Start with an unassigned [good first issue](https://github.com/TheJenilDGohel/enhanced_jailbreak_root_detection/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) or [help wanted](https://github.com/TheJenilDGohel/enhanced_jailbreak_root_detection/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22). Comment with your proposed scope before working on a larger change; let the maintainer know if you stop working on a task. Contributions to examples, documentation and synthetic regression fixtures are welcome.

### Reporting Bugs 🐛
- Use the [GitHub issue tracker](https://github.com/TheJenilDGohel/enhanced_jailbreak_root_detection/issues) to report bugs.
- Describe the steps to reproduce the issue.
- Include information about your environment (Flutter version, OS, device model).
- If the app crashes, include only relevant redacted logs; do not upload credentials, identifiers or personal data.
- For security-sensitive findings, use [SECURITY.md](SECURITY.md) rather than a public issue.

### Suggesting Enhancements ✨
- Open an issue with a clear title and description.
- Explain why this enhancement would be useful.

### Pull Requests 🛠️
- Fork the repo and create your branch from `main`.
- If you've added code that should be tested, add tests.
- Ensure the test suite passes (`flutter test`).
- Make sure your code lints (`flutter analyze`).
- Follow the existing code style.

## 📝 Commit Messages
- Use clear and descriptive commit messages.
- Reference issues and pull requests where appropriate.

## 🧪 Testing
For logic changes, add tests using synthetic fixtures or the existing mocked Pigeon API. The pub package tests live in `test/`, the checked-in schema in `pigeons/`, and the demo in `example/`. Native implementations belong in `android/` (Kotlin/C++) and `ios/` (Swift); do not edit generated Pigeon outputs by hand. State whether a real Android/iOS device or simulator was tested. Never claim that a clean result proves a device is trustworthy.

```bash
flutter pub get
(cd example && flutter pub get)
dart format --output=none --set-exit-if-changed lib test pigeons example/lib example/test
dart analyze
flutter test
(cd example && flutter test)
```

See the [CI workflow](.github/workflows/flutter_plugin.yml) for APK, CocoaPods and SPM build checks. If a platform is unavailable, report it rather than marking that check as passed. Do not publish the plugin or use production credentials during contribution work.

## 📜 Code of Conduct
By participating in this project, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md).

## 💎 Design Goals
- **Minimal False Positives:** We prioritize not blocking real users.
- **Resource Safety:** No file descriptor leaks or memory bloat.
- **Up-to-date:** Support the latest Android/iOS features (like 16KB pages).

Thanks again for your help!
