// swift-tools-version:6.4
import PackageDescription

// 示例工程的壳包：把 Example 直接 import 的依赖收拢成一个静态产品，target 只链接它。
let package = Package(
    name: "JSNetworkExamplePackage",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17)
    ],
    products: [
        .library(name: "JSNetworkExampleDeps", type: .static, targets: ["Default"])
    ],
    dependencies: [
        .package(path: "../.."),
        .package(url: "https://github.com/CloudlessMoon/AFNetworking", .upToNextMinor(from: "4.0.1")),
        .package(url: "https://github.com/Alamofire/Alamofire", .upToNextMajor(from: "5.12.2")),
    ],
    targets: [
        .target(
            name: "Default",
            dependencies: [
                .product(name: "JSNetwork", package: "JSNetwork"),
                .product(name: "AFNetworking", package: "AFNetworking"),
                .product(name: "Alamofire", package: "Alamofire")
            ]
        )
    ],
    swiftLanguageModes: [.v5]
)
