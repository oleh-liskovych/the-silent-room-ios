// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TheSilentRoom",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "TheSilentRoom", targets: ["TheSilentRoom"])
    ],
    targets: [
        .target(
            name: "TheSilentRoom",
            path: "TheSilentRoom/TheSilentRoom"
        )
    ]
)
