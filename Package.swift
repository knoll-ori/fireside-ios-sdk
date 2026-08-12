// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FiresideSDK",
    platforms: [.iOS(.v15)],
    products: [.library(name: "FiresideSDK", targets: ["FiresideSDK"])],
    targets: [
        .binaryTarget(
            name: "FiresideSDK",
            url: "https://github.com/fireside-hq/fireside-ios-sdk/releases/download/0.4.0/FiresideSDK.xcframework.zip",
            checksum: "dca646452f202b1e5ab56ded0f20b34f0cf972a8800bb3b0b27f305d6db16342"
        )
    ]
)
