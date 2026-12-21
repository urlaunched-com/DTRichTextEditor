// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DTRichTextEditor",
    platforms: [
        .iOS("18.0"),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "DTRichTextEditor",
            targets: ["DTRichTextEditor"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/urlaunched-com/DTCoreText.git", exact: "1.6.28-spm.1"),
        .package(url: "https://github.com/urlaunched-com/DTFoundation.git", exact: "1.7.19-spm.1"),
        .package(url: "https://github.com/urlaunched-com/DTLoupe.git", exact: "1.5.9-spm.1"),
        .package(url: "https://github.com/urlaunched-com/DTWebArchive.git", exact: "0.0.3-spm.1"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "DTRichTextEditor",
            dependencies: [
                .product(name: "DTCoreText", package: "DTCoreText"),
                .product(name: "DTFoundation", package: "DTFoundation"),
                .product(name: "DTLoupe", package: "DTLoupe"),
                .product(name: "DTWebArchive", package: "DTWebArchive"),
            ],
            path: ".",
            exclude: [
                "LICENSE",
                "Readme.markdown",
                // Everything below is outside the library sources the app compiled through CocoaPods.
                "AppledocSettings.plist",
                "Core/DTRichTextEditor-Info.plist",
                "Core/DTRichTextEditor-Prefix.pch",
                "DTRichTextEditor.podspec",
                "DTRichTextEditor.xcodeproj",
                "Default-568h@2x.png",
                "Demo",
                "Documentation",
                "Package.swift",
                "build.gradle",
                "gradle",
                "gradlew",
            ],
            cSettings: [
                .headerSearchPath("include/DTRichTextEditor"),
                .define("NS_BLOCK_ASSERTIONS", to: "1", .when(configuration: .release)),
            ],
            swiftSettings: [
                .enableUpcomingFeature("MemberImportVisibility"),
            ],
            linkerSettings: [
                .linkedFramework("AssetsLibrary"),
            ]
        ),
    ]
)
