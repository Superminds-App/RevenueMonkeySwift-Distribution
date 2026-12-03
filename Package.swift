// swift-tools-version:5.9
// RevenueMonkey iOS SDK — binary distribution for Swift Package Manager.
// Source of truth: https://github.com/Superminds-App/revenuemonkey-purchases-ios

import PackageDescription

let package = Package(
    name: "RevenueMonkey",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "RevenueMonkey", targets: ["RevenueMonkeyTarget"]),
        .library(name: "RevenueMonkeyUI", targets: ["RevenueMonkeyUITarget"])
    ],
    targets: [
        .binaryTarget(
            name: "RevenueMonkey",
            url: "https://github.com/Superminds-App/revenuemonkey-purchases-ios-spm/releases/download/1.0.0/RevenueMonkey-1.0.0.zip",
            checksum: "90788f99a268c7b1a5e73670e7387e81a28f24249767129d650a0f2930c50979"
        ),
        .target(
            name: "RevenueMonkeyTarget",
            dependencies: ["RevenueMonkey"],
            path: "Sources/RevenueMonkeyTarget"
        ),
        .binaryTarget(
            name: "RevenueMonkeyUI",
            url: "https://github.com/Superminds-App/revenuemonkey-purchases-ios-spm/releases/download/1.0.0/RevenueMonkeyUI-1.0.0.zip",
            checksum: "ce5a9e244aaafb16c93868d7c441b634c1268505a3470bb67a90633dba202042"
        ),
        .target(
            name: "RevenueMonkeyUITarget",
            dependencies: ["RevenueMonkeyUI", "RevenueMonkeyTarget"],
            path: "Sources/RevenueMonkeyUITarget"
        )
    ]
)
