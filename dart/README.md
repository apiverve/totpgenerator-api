# TOTP Generator API - Dart/Flutter Client

TOTP Generator creates time-based one-time passwords compatible with authenticator apps using standard TOTP algorithms.

[![pub package](https://img.shields.io/pub/v/apiverve_totpgenerator.svg)](https://pub.dev/packages/apiverve_totpgenerator)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [TOTP Generator API](https://apiverve.com/marketplace/totpgenerator?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_totpgenerator: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_totpgenerator/apiverve_totpgenerator.dart';

void main() async {
  final client = TotpgeneratorClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'secret': 'JBSWY3DPEHPK3PXP',
      'digits': 6,
      'period': 30
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "token": "260025",
    "digits": 6,
    "period": 30,
    "timeRemaining": 25,
    "expiresAt": "2026-01-01T00:00:30.000Z",
    "algorithm": "SHA1"
  }
}
```

## API Reference

- **API Home:** [TOTP Generator API](https://apiverve.com/marketplace/totpgenerator?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/totpgenerator](https://docs.apiverve.com/ref/totpgenerator?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
