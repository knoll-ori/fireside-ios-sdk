// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FiresideSDK",
    platforms: [.iOS(.v15)],
    products: [.library(name: "FiresideSDK", targets: ["FiresideSDK"])],
    targets: [
        .binaryTarget(
            name: "FiresideSDK",
            url: "https://github.com/fireside-hq/fireside-ios-sdk/releases/download/0.2.0-test/FiresideSDK.xcframework.zip",
            checksum: "5737452a95e11e864c7ea1f1114b199fd72d5ff3b740fcf2d795254aa3fafa17"
        )
    ]
)
