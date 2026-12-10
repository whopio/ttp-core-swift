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
            url: "https://github.com/whopio/ttp-core-swift/releases/download/1.2.0/WhopTTPCore.xcframework.zip",
            checksum: "c925b2909779d1d7deb7828752178d558920831d69fa989c5aac575e48b7bc17"
        ),
    ],
    swiftLanguageModes: [.v5]
)
