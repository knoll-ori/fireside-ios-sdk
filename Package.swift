// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FiresideSDK",
    platforms: [.iOS(.v15)],
    products: [.library(name: "FiresideSDK", targets: ["FiresideSDK"])],
    targets: [
        .binaryTarget(
            name: "FiresideSDK",
            url: "https://github.com/fireside-hq/fireside-ios-sdk/releases/download/0.0.1-test2/FiresideSDK.xcframework.zip",
            checksum: "19122c6b4f8109e45e5b515e98f2185712439f2e8e4924e1dd971777da9d4a2c"
        )
    ]
)
