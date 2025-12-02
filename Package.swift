// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ThetaClientSPM",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "ThetaClient",
            targets: ["ThetaClientWrapper"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "THETAClient",
            path: "Resources/THETAClient.xcframework"
        ),
        .target(
            name: "ThetaClientWrapper",
            dependencies: ["THETAClient"],
            path: "Sources/ThetaClient",
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        )
    ]
)
