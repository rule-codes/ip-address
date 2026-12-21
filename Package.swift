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
        .package(url: "https://github.com/rule-codes/internet-protocol", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-791", branch: "main", traits: ["Coder"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4291", branch: "main", traits: ["Coder"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5952", branch: "main", traits: ["Coder"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4007", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-9945", branch: "main"),
    ],
    targets: [
        .target(
            name: "IP Address",
            dependencies: [
                .product(name: "Internet Protocol", package: "internet-protocol"),
                .product(name: "IETF RFC 791", package: "ietf-rfc-791"),
                .product(name: "IETF RFC 4291", package: "ietf-rfc-4291"),
                .product(name: "IETF RFC 5952", package: "ietf-rfc-5952"),
                .product(name: "IETF RFC 4007", package: "ietf-rfc-4007"),
            ]
        ),
        .target(
            name: "IP Address ISO 9945",
            dependencies: [
                .target(name: "IP Address"),
                .product(
                    name: "ISO 9945 Kernel Socket Address",
                    package: "iso-9945",
                    condition: .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux], traits: ["ISO_9945"])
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
                    condition: .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux], traits: ["ISO_9945"])
                ),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
