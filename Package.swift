// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "StyleKit",
    platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v16)],
    products: [.library(name: "StyleKit", targets: ["StyleKit"])],
    targets: [
        .target(name: "StyleKit"),
        .testTarget(name: "StyleKitTests", dependencies: ["StyleKit"]),
    ]
)
