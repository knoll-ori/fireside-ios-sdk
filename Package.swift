// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FiresideSDK",
    platforms: [.iOS(.v15)],
    products: [.library(name: "FiresideSDK", targets: ["FiresideSDK"])],
    targets: [
        .binaryTarget(
            name: "FiresideSDK",
            url: "https://github.com/fireside-hq/fireside-ios-sdk/releases/download/0.0.1-test4/FiresideSDK.xcframework.zip",
            checksum: "80524bda8dae0a965ea7263217510b382f37425df698730bdd8cfeceb74a626f"
        )
    ]
)
