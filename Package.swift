// swift-tools-version:6.4

import PackageDescription

let package = Package(
    name: "JSNetwork",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17),
    ],
    products: [
        .library(
            name: "JSNetwork",
            targets: ["JSNetwork"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/AFNetworking/AFNetworking", .upToNextMinor(from: "4.0.1")),
    ],
    targets: [
        .target(
            name: "JSNetworkObjC",
            dependencies: [
                .product(name: "AFNetworking", package: "AFNetworking"),
            ],
            path: "Sources",
            exclude: ["Swift"],
            cSettings: [
                // 公开头都在 include/JSNetwork/ 下，消费方按 <JSNetwork/名> 引用；自己的 .m 仍按平铺名引头，靠这条搜索路径找到
                .headerSearchPath("include/JSNetwork")
            ]
        ),
        .target(
            name: "JSNetwork",
            dependencies: [
                .target(name: "JSNetworkObjC"),
            ],
            path: "Sources/Swift"
        ),
    ],
    swiftLanguageModes: [.v5]
)
