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
            url: "https://github.com/whopio/ttp-core-swift/releases/download/1.3.1/WhopTTPCore.xcframework.zip",
            checksum: "62ff796de03526e866d70c937b866539b18e2d3893b7e5074938f1f0261fe7c7"
        ),
    ],
    swiftLanguageModes: [.v5]
)
