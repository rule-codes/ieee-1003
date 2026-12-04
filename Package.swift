// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ieee-1003",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "IEEE_1003",
            targets: ["IEEE_1003"]
        ),
        .library(
            name: "IEEE_1003 Test Support",
            targets: ["IEEE_1003 Test Support"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ieee", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/parser",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/text",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/index",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "IEEE_1003",
            dependencies: [
                .product(name: "IEEE", package: "ieee"),
                .product(name: "Parser", package: "parser"),
                .product(name: "Text", package: "text"),
                .product(name: "Index", package: "index"),
            ]
        ),
        .target(
            name: "IEEE_1003 Test Support",
            dependencies: [
                .target(name: "IEEE_1003"),
                .product(name: "Text Test Support", package: "text"),
                .product(name: "Index Test Support", package: "index"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "IEEE_1003 Tests",
            dependencies: [.target(name: "IEEE_1003 Test Support")]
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
