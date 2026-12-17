// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "libarchive_ios-rootshell",
    platforms: [
        .iOS(.v14),
        .macCatalyst(.v14),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "libarchive_ios", targets: ["libarchive_ios"]),
    ],
    targets: [
        .binaryTarget(
            name: "libarchive_ios",
            url: "https://github.com/kitknox/libarchive_ios-rootshell/releases/download/v0.1.3/libarchive_ios.xcframework.zip",
            checksum: "d1419786e01b472f1ab4757530ad7be61adcbfb2675ae3e33ed91aa3611771f6"
        ),
    ]
)
