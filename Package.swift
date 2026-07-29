// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FiresideSDK",
    platforms: [.iOS(.v15)],
    products: [.library(name: "FiresideSDK", targets: ["FiresideSDK"])],
    targets: [
        .binaryTarget(
            name: "FiresideSDK",
            url: "https://github.com/fireside-hq/fireside-ios-sdk/releases/download/0.1.1/FiresideSDK.xcframework.zip",
            checksum: "239b2b9f6eef9fb5684da7bba16f5a3dcf49d63e5d13b8dc4d0585f01245e577"
        )
    ]
)
