// swift-tools-version:5.9
// RevenueMonkey iOS SDK — Swift Package Manager distribution.
// Source of truth: https://github.com/Superminds-App/revenuemonkey-purchases-ios

import PackageDescription

// #if os(visionOS) can't really be used in Xcode 13, so we use this instead.
let visionOSSetting: SwiftSetting = .define("VISION_OS", .when(platforms: [.visionOS]))

let package = Package(
    name: "RevenueMonkey",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v10_15),
        .watchOS("6.2"),
        .tvOS(.v13),
        .iOS(.v13),
        .visionOS(.v1)
    ],
    products: [
        .library(name: "RevenueMonkey",
                 targets: ["RevenueMonkey"]),
        .library(name: "RevenueMonkey_CustomEntitlementComputation",
                 targets: ["RevenueMonkey_CustomEntitlementComputation"]),
        .library(name: "ReceiptParser",
                 targets: ["ReceiptParser"]),
        .library(name: "RevenueMonkeyUI",
                 targets: ["RevenueMonkeyUI"])
    ],
    targets: [
        .target(name: "RevenueMonkey",
                path: "Sources",
                exclude: ["Info.plist", "LocalReceiptParsing/ReceiptParser-only-files"],
                resources: [
                    .copy("../Sources/PrivacyInfo.xcprivacy")
                ],
                swiftSettings: [visionOSSetting]),
        .target(name: "RevenueMonkey_CustomEntitlementComputation",
                path: "CustomEntitlementComputation",
                exclude: ["Info.plist", "LocalReceiptParsing/ReceiptParser-only-files"],
                resources: [
                    .copy("PrivacyInfo.xcprivacy")
                ],
                swiftSettings: [
                    .define("ENABLE_CUSTOM_ENTITLEMENT_COMPUTATION"),
                    visionOSSetting
                ]),
        .target(name: "ReceiptParser",
                path: "LocalReceiptParsing"),
        .target(name: "RevenueMonkeyUI",
                dependencies: ["RevenueMonkey"],
                path: "RevenueMonkeyUI",
                resources: [
                    .process("Resources/icons.xcassets"),
                    .process("Resources/Media.xcassets")
                ])
    ]
)
