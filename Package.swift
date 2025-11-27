// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "URLSessionRedirectTest",
    platforms: [.macOS(.v13)],
    products: [],
    dependencies: [],
    targets: [
        .testTarget(
            name: "Tests",
            path: "./",
            sources: ["Tests.swift"]
        )
    ]
)
