// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "WhopTTPCore",
    platforms: [
        .iOS(.v18),
    ],
    products: [
        .library(
            name: "WhopTTPCore",
            targets: ["WhopTTPCoreBootstrap"]
        ),
    ],
    targets: [
        .target(
            name: "WhopTTPCoreBootstrap",
            dependencies: ["WhopTTPCoreFramework"],
            path: "Sources"
        ),
        .binaryTarget(
            name: "WhopTTPCoreFramework",
            url: "https://github.com/whopio/ttp-core-swift/releases/download/1.1.0/WhopTTPCore.xcframework.zip",
            checksum: "712f7621ee8b0b2aed06ec5f8973cb89a68d8ee695cc3fa0f3e168fa0adf0429"
        ),
    ],
    swiftLanguageModes: [.v5]
)
