// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ReaderWriterProblemPlayground",
    platforms: [.iOS(.v18), .macOS(.v13)],
    products: [
        .library(
            name: "ReaderWriterProblemPlayground",
            targets: ["ReaderWriterProblemPlayground"]
        ),
    ],
    targets: [
        .target(
            name: "ReaderWriterProblemPlayground"
        ),
        .testTarget(
            name: "ReaderWriterProblemPlaygroundTests",
            dependencies: ["ReaderWriterProblemPlayground"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
