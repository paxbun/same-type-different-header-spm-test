// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SameTypeDifferentHeaderSpmTest",
    targets: [
        .executableTarget(
            name: "SameTypeDifferentHeaderSpmTest",
            dependencies: [
                "FirstCLibrary",
                "SecondCLibrary",
            ],
        ),
        .binaryTarget(
            name: "FirstCLibrary",
            path: "Frameworks/FirstCLibrary.xcframework",
        ),
        .binaryTarget(
            name: "SecondCLibrary",
            path: "Frameworks/SecondCLibrary.xcframework",
        ),
    ]
)
