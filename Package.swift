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
            url: "https://github.com/whopio/ttp-core-swift/releases/download/1.0.0/WhopTTPCore.xcframework.zip",
            checksum: "a7e2737678eaf2e326f767e465aad1817bd572d470e0d8d432087ee45bd719cf"
        ),
    ],
    swiftLanguageModes: [.v5]
)
