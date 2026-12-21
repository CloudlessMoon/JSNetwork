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
            name: "JSNetworkCore",
            targets: ["JSNetworkCore"]
        ),
        .library(
            name: "JSNetworkExtensionForSwift",
            targets: ["JSNetworkCore", "JSNetworkExtensionForSwift"]
        ),
        .library(
            name: "JSNetworkRequestForAFNetworking",
            targets: ["JSNetworkCore", "JSNetworkRequestForAFNetworking"]
        ),
        .library(
            name: "JSNetworkRequestForAlamofire",
            targets: ["JSNetworkCore", "JSNetworkRequestForAlamofire"]
        ),
        .library(
            name: "JSNetworkPlugins",
            targets: ["JSNetworkCore", "JSNetworkPlugins"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/CloudlessMoon/AFNetworking", .upToNextMinor(from: "4.0.1")),
        .package(url: "https://github.com/Alamofire/Alamofire", .upToNextMajor(from: "5.12.2")),
    ],
    targets: [
        .target(
            name: "JSNetwork",
            dependencies: [
                .target(name: "JSNetworkCore"),
                .target(name: "JSNetworkExtensionForSwift"),
                .target(name: "JSNetworkRequestForAFNetworking"),
                .target(name: "JSNetworkRequestForAlamofire"),
                .target(name: "JSNetworkPlugins")
            ],
            path: "Sources/JSNetwork"
        ),
        .target(
            name: "JSNetworkCore",
            dependencies: [],
            path: "Sources",
            exclude: [
                "Swift",
                "Plugins",
                "JSNetwork",
                "Request/AFNetworking",
                "Request/Alamofire"
            ],
            cSettings: [
                // 公开头都在 include/JSNetwork/ 下，消费方按 <JSNetwork/名> 引用；自己的 .m 仍按平铺名引头，靠这条搜索路径找到
                .headerSearchPath("include/JSNetwork")
            ]
        ),
        .target(
            name: "JSNetworkExtensionForSwift",
            dependencies: [
                .target(name: "JSNetworkCore"),
            ],
            path: "Sources/Swift"
        ),
        .target(
            name: "JSNetworkPlugins",
            dependencies: [
                .target(name: "JSNetworkCore"),
            ],
            path: "Sources/Plugins",
            cSettings: [
                .headerSearchPath("include/JSNetworkPlugins")
            ]
        ),
        .target(
            name: "JSNetworkRequestForAFNetworking",
            dependencies: [
                .target(name: "JSNetworkCore"),
                .product(name: "AFNetworking", package: "AFNetworking"),
            ],
            path: "Sources/Request/AFNetworking",
            cSettings: [
                .headerSearchPath("include/JSNetworkRequestForAFNetworking")
            ]
        ),
        .target(
            name: "JSNetworkRequestForAlamofire",
            dependencies: [
                .target(name: "JSNetworkCore"),
                .product(name: "Alamofire", package: "Alamofire"),
            ],
            path: "Sources/Request/Alamofire"
        ),
    ],
    swiftLanguageModes: [.v5]
)
