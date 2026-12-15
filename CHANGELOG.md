# Changelog

All notable changes to WhopTTPCore, the processor-neutral core of the Whop Tap to Pay SDK, are documented here.

## [1.3.1] - 2026-12-14

- Fixed: switching over `TapToPay.Phase` no longer warns, and no longer fails in Swift 6 mode. The docs' readiness snippets now include `@unknown default`.

## [1.3.0] - 2026-12-13

- **Deprecated:** version 1.3 deprecates the three public `charge` methods, `charge(variantID:email:metadata:)`, `charge(_:currency:email:metadata:)` and `charge(paymentID:)`, with the message "Use checkout(_:) or TapToPayCheckout. Charging from your own screens is removed in 2.0." Version 2.0 removes them.
- Added `TapToPayError.Code.brandingNotShown`. A `TapToPay` made with a token provider asks the reader to confirm Whop's branding is on screen before each charge, and throws it when it isn't.
- `TapToPayPayment.card` is public: the card's `brand`, `brandName` and `last4`. `TapToPayPayment(id:status:total:canAttachBuyer:card:)` builds one for previews and tests.
- Added `TapToPay.isAuthorizing`, true while Whop confirms a card the reader has read, once Apple's Tap to Pay screen has closed.
- Fixed: `charge(_:currency:)` sends the amount in the currency's whole minor units, the ones Whop charges in. An amount written as a literal, such as `19.99`, was sent as 19.98999… and was likely refused. A fraction smaller than the minor unit is dropped, never rounded up.

## [1.2.0] - 2026-12-10

- Added `TapToPay.hasAcceptedTerms()` and `TapToPay.presentContent(_:from:)`.

## [1.1.0] - 2026-12-06

- Added `TapToPay.charge(paymentID:)`, which collects a payment your server created instead of creating one.

## [1.0.0] - 2026-12-02

- First release: `TapToPay`, `TapToPayPayment`, `TapToPayAmount`, `TapToPayReadiness`, `TapToPayEnvironment` and `TapToPayError`, plus the `TTPReader` protocol behind `@_spi(Reader)`. Install `WhopTTP` rather than this package directly.
- Added `TapToPay.prepare()` to the public API. It was available only to the Whop app.
