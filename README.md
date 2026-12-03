# RevenueMonkey iOS SDK — binary distribution (Swift Package Manager)

This repository contains the `Package.swift` and the XCFramework release assets for the RevenueMonkey iOS SDK. Source, tests and examples live in the private [`revenuemonkey-purchases-ios`](https://github.com/Superminds-App/revenuemonkey-purchases-ios) repository.

## Install

In Xcode, choose **File → Add Package Dependencies**, enter `https://github.com/Superminds-App/revenuemonkey-purchases-ios-spm`, and pick the exact version `1.0.0`. Add the `RevenueMonkey` product. Add `RevenueMonkeyUI` too if you use paywalls.

```swift
.package(url: "https://github.com/Superminds-App/revenuemonkey-purchases-ios-spm", exact: "1.0.0")
// Products: "RevenueMonkey" and "RevenueMonkeyUI"
```

This repository is private: sign in to GitHub in Xcode with an account that has access.

```swift
import RevenueMonkey
// or, for paywalls and Customer Center
import RevenueMonkeyUI
```

## Binary

| Product | File | SHA256 |
|---|---|---|
| `RevenueMonkey` | `RevenueMonkey-1.0.0.zip` | `90788f99a268c7b1a5e73670e7387e81a28f24249767129d650a0f2930c50979` |
| `RevenueMonkeyUI` | `RevenueMonkeyUI-1.0.0.zip` | `ce5a9e244aaafb16c93868d7c441b634c1268505a3470bb67a90633dba202042` |

Both are dynamic XCFrameworks with device (`arm64`) and simulator (`arm64` + `x86_64`) slices, built with library evolution enabled. Minimum iOS 15.0.

## Products

| Product | What it is |
|---|---|
| `RevenueMonkey` | The core SDK: StoreKit 1 and 2, customer info, offerings and purchases |
| `RevenueMonkeyUI` | RevenueMonkeyUI paywalls and Customer Center |

`RevenueMonkeyUI` links `RevenueMonkey`, so add both products when you use paywalls.

## Configure

```swift
import RevenueMonkey

Purchases.configure(withAPIKey: "appl_...")
```

RevenueMonkey Cloud is the default API host (`https://api.revenuemonkey.app`). For a self-hosted server, set `Purchases.proxyURL` before `configure`.

Full guide: https://revenuemonkey.app/docs/sdks/ios
