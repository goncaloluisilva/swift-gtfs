// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "swift-gtfs",
    products: [
        .library(
            name: "SwiftGTFS",
            targets: ["SwiftGTFS"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-protobuf.git", from: "1.44.0")
    ],
    targets: [
        .target(
            name: "SwiftGTFS",
            dependencies: [
                .product(name: "SwiftProtobuf", package: "swift-protobuf")
            ]
        ),
        .testTarget(
            name: "SwiftGTFSTests",
            dependencies: ["SwiftGTFS"]
        ),
    ]
)
