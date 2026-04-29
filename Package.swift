// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "LocalMind",
    platforms: [.iOS(.v17)],
    dependencies: [
        .package(url: "https://github.com/ml-explore/mlx-swift", from: "0.21.0"),
        .package(url: "https://github.com/ml-explore/mlx-swift-examples", from: "0.21.0"),
    ]
)
