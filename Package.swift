// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iec-80000-13",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IEC 80000-13", targets: ["IEC 80000-13"]),
        .library(name: "IEC 80000-13 Shared", targets: ["IEC 80000-13 Shared"]),
        .library(name: "IEC 80000-13 Formatting", targets: ["IEC 80000-13 Formatting"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iec", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-80000-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/formatter", branch: "main", traits: ["Byte", "Conversions", "Radix"]),
    ],
    targets: [

        .target(
            name: "IEC 80000-13 Shared",
            dependencies: [
                .product(name: "IEC", package: "iec")
            ]
        ),

        .target(
            name: "IEC 80000-13",
            dependencies: [
                .target(name: "IEC 80000-13 Shared")
            ]
        ),

        .target(
            name: "IEC 80000-13 Formatting",
            dependencies: [
                .target(name: "IEC 80000-13"),
                .product(name: "ISO 80000-1", package: "iso-80000-1"),
                .product(name: "Formatter", package: "formatter"),
            ]
        ),

        .testTarget(
            name: "IEC 80000-13 Tests",
            dependencies: [
                .target(name: "IEC 80000-13")
            ]
        ),
        .testTarget(
            name: "IEC 80000-13 Formatting Tests",
            dependencies: [
                .target(name: "IEC 80000-13 Formatting")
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
