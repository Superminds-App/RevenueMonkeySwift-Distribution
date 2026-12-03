# RevenueMonkey iOS SDK — Swift Package Manager distribution

This repository contains the RevenueMonkey iOS SDK sources and the `Package.swift` that Swift Package Manager uses. The source of truth, tests and examples live in the private [`revenuemonkey-purchases-ios`](https://github.com/Superminds-App/revenuemonkey-purchases-ios) repository.

## Install

In Xcode, choose **File → Add Package Dependencies**, enter `https://github.com/Superminds-App/revenuemonkey-purchases-ios-spm`, and pick the exact version `1.0.0`. Add the `RevenueMonkey` product. Add `RevenueMonkeyUI` too if you use paywalls.

```swift
.package(url: "https://github.com/Superminds-App/revenuemonkey-purchases-ios-spm", exact: "1.0.0")
// Products: "RevenueMonkey" and "RevenueMonkeyUI"
```

This repository is private: sign in to GitHub in Xcode with an account that has access.

## Products

| Product | What it is |
|---|---|
| `RevenueMonkey` | The core SDK: StoreKit 1 and 2, customer info, offerings and purchases |
| `RevenueMonkeyUI` | RevenueMonkeyUI paywalls and Customer Center |
| `ReceiptParser` | Local receipt parsing |
| `RevenueMonkey_CustomEntitlementComputation` | The SDK in custom entitlement computation mode |

## Platforms

iOS 13+, macOS 10.15+, tvOS 13+, watchOS 6.2+ and visionOS 1+.

## Configure

```swift
import RevenueMonkey

Purchases.configure(withAPIKey: "appl_...")
```

RevenueMonkey Cloud is the default API host (`https://api.revenuemonkey.app`). For a self-hosted server, set `Purchases.proxyURL` before `configure`.

Full guide: https://revenuemonkey.app/docs/sdks/ios
