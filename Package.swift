// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MKSupport",
    platforms: [.iOS(.v16)],
    products: [.library(name: "MKSupport", targets: ["MKSupport"])],
    dependencies: [
        .package(url: "https://github.com/pujiaxin33/JXPagingView.git", from: "2.1.3"),
        .package(url: "https://github.com/pujiaxin33/JXSegmentedView.git", from: "1.4.1")
    ],
    targets: [
        .target(name: "MKSupport", dependencies: [
            .product(name: "JXPagingView", package: "JXPagingView"),
            .product(name: "JXSegmentedView", package: "JXSegmentedView")
        ], path: "MKSupport/Classes")
    ]
)
