// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ip-address",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "IP Address",
            targets: ["IP Address"]
        ),
        .library(
            name: "IP Address ISO 9945",
            targets: ["IP Address ISO 9945"]
        ),
    ],
    traits: [
        .trait(name: "ISO_9945", description: "Conversions between IP addresses and ISO 9945 socket addresses")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ipv4-standard", branch: "main"),
        .package(url: "https://github.com/rule-codes/ipv6-standard", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-9945", branch: "main"),
    ],
    targets: [
        .target(
            name: "IP Address",
            dependencies: [
                .product(name: "IPv4 Standard", package: "ipv4-standard"),
                .product(name: "IPv6 Standard", package: "ipv6-standard"),
            ]
        ),
        .target(
            name: "IP Address ISO 9945",
            dependencies: [
                .target(name: "IP Address"),
                .product(
                    name: "ISO 9945 Kernel Socket Address",
                    package: "iso-9945",
                    condition: .when(
                        platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux],
                        traits: ["ISO_9945"]
                    )
                ),
            ]
        ),
        .testTarget(
            name: "IP Address Tests",
            dependencies: [
                .target(name: "IP Address")
            ]
        ),
        .testTarget(
            name: "IP Address ISO 9945 Tests",
            dependencies: [
                .target(name: "IP Address ISO 9945"),
                .target(name: "IP Address"),
                .product(
                    name: "ISO 9945 Kernel Socket Address",
                    package: "iso-9945",
                    condition: .when(
                        platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux],
                        traits: ["ISO_9945"]
                    )
                ),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    let ecosystem: [SwiftSetting] = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableUpcomingFeature("InferIsolatedConformances"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
