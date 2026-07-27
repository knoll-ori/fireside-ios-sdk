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
            checksum: "9c1c973041ac02498f78a7fd2fa4b5ef70a3154a21628cb8015e3ec2970a9665"
        )
    ]
)
