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
            url: "https://github.com/kitknox/libarchive_ios-rootshell/releases/download/v0.1.5/libarchive_ios.xcframework.zip",
            checksum: "c74218c1d205e677b882e8970eecc13c053be826f532676c8f0fa55567ab468d"
        ),
    ]
)
