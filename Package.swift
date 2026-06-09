// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GojuonDesktop",
    platforms: [.macOS(.v13)],
    products: [
        .executable(name: "GojuonDesktop", targets: ["GojuonDesktop"])
    ],
    targets: [
        .executableTarget(
            name: "GojuonDesktop",
            path: "Sources/GojuonDesktop"
        ),
        .testTarget(
            name: "GojuonDesktopTests",
            dependencies: ["GojuonDesktop"],
            path: "Tests/GojuonDesktopTests"
        )
    ]
)
