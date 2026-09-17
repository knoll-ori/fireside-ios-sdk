// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FiresideSDK",
    platforms: [.iOS(.v15)],
    products: [.library(name: "FiresideSDK", targets: ["FiresideSDK"])],
    targets: [
        .binaryTarget(
            name: "FiresideSDK",
            url: "https://github.com/fireside-hq/fireside-ios-sdk/releases/download/1.0.0/FiresideSDK.xcframework.zip",
            checksum: "8fa252fe1280cb5e22e70f1b193a903a89fdce3b421c5b2f6cb12fea0d32d7a5"
        )
    ]
)
