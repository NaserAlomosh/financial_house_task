# Financial House mobile top-up

Flutter assessment app for topping up UAE mobile numbers.

## Run locally

Use Flutter 3.44.4 with Dart 3.12.2 and run:

```sh
flutter pub get
flutter run
```

The default MockAPI fixture is unverified user 1. To use the verified fixture:

```sh
flutter run --dart-define=MOCK_USER_ID=2
```

Use `--dart-define=MOCK_API_URL=https://YOUR_HOST/api/v1/` to point the app to a separate copy of the mock.

## Behavior and assumptions

- The balance covers the selected amount and the AED 3 fee. Monthly limits count top-up principal, using the UAE calendar month (UTC+4).
- All API amounts are integer fils. The unverified monthly limit is AED 500 per beneficiary and the verified limit is AED 1,000. The combined limit is AED 3,000.
- The app reads wallet settings and transactions from `users/:id` and active beneficiaries from `beneficiaries`. It saves a top-up by updating balance and transaction history together in a single mock request.
- The MockAPI fixtures are public, shared demo data. The app refreshes data before writes and serializes its own operations. A production backend would enforce limits and idempotency server-side under concurrent writes.
- When refresh fails after a successful load, the app retains the last loaded data during the session and disables changes until it reconnects. It does not queue offline transactions.

## Checks

```sh
flutter analyze
flutter test
```

Unit tests for the top-up rules are planned separately.
# financial_house_task
