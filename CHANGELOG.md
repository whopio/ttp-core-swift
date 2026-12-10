# Changelog

All notable changes to WhopTTPCore, the processor-neutral core of the Whop Tap to Pay SDK, are documented here.

## [1.2.0] - 2026-12-10

- Added `TapToPay.hasAcceptedTerms()` and `TapToPay.presentContent(_:from:)`.

## [1.1.0] - 2026-12-06

- Added `TapToPay.charge(paymentID:)`, which collects a payment your server created instead of creating one.

## [1.0.0] - 2026-12-02

- First release: `TapToPay`, `TapToPayPayment`, `TapToPayAmount`, `TapToPayReadiness`, `TapToPayEnvironment` and `TapToPayError`, plus the `TTPReader` protocol behind `@_spi(Reader)`. Install `WhopTTP` rather than this package directly.
- Added `TapToPay.prepare()` to the public API. It was available only to the Whop app.
