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
        .library(
            name: "JSNetworkRequestForAFNetworking",
            targets: ["JSNetworkObjC", "JSNetworkRequestForAFNetworking"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/CloudlessMoon/AFNetworking", .upToNextMinor(from: "4.0.1")),
    ],
    targets: [
        .target(
            name: "JSNetwork",
            dependencies: [
                .target(name: "JSNetworkObjC")
            ],
            path: "Sources/Swift"
        ),
        .target(
            name: "JSNetworkObjC",
            dependencies: [],
            path: "Sources",
            exclude: [
                "Swift",
                "Request/AFNetworking"
            ],
            cSettings: [
                // 公开头都在 include/JSNetwork/ 下，消费方按 <JSNetwork/名> 引用；自己的 .m 仍按平铺名引头，靠这条搜索路径找到
                .headerSearchPath("include/JSNetwork")
            ]
        ),
        .target(
            name: "JSNetworkRequestForAFNetworking",
            dependencies: [
                .target(name: "JSNetworkObjC"),
                .product(name: "AFNetworking", package: "AFNetworking"),
            ],
            path: "Sources/Request/AFNetworking",
            cSettings: [
                .headerSearchPath("include/JSNetworkRequestForAFNetworking")
            ]
        )
    ],
    swiftLanguageModes: [.v5]
)
