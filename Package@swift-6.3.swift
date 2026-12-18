// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let swiftSettings: [SwiftSetting] = [
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("MemberImportVisibility")
]

let package = Package(
    name: "CompatibilityMutex",
    platforms: [
        .macOS(.v14),
        .macCatalyst(.v17),
        .iOS(.v17),
        .watchOS(.v10),
        .tvOS(.v17),
        .visionOS(.v2)
    ],
    products: [
        .library(
            name: "CompatibilityMutex",
            targets: ["CompatibilityMutex"]
        )
    ],
    targets: [
        .target(
            name: "CompatibilityMutex",
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "CompatibilityMutexTests",
            dependencies: ["CompatibilityMutex"],
            swiftSettings: swiftSettings
        )
    ]
)
