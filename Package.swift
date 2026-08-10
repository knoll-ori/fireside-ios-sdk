// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FiresideSDK",
    platforms: [.iOS(.v15)],
    products: [.library(name: "FiresideSDK", targets: ["FiresideSDK"])],
    targets: [
        .binaryTarget(
            name: "FiresideSDK",
            url: "https://github.com/fireside-hq/fireside-ios-sdk/releases/download/0.3.0/FiresideSDK.xcframework.zip",
            checksum: "8c21fda82e443c9eb57dcf7ba124fa1996ba3e5d8abcd3d211de168fddbe0efb"
        )
    ]
)
