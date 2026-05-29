// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ironSourceMediationGeniee",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "ironSourceMediationGeniee",
            targets: ["ironSourceMediationGenieeTarget"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/geniee-ssp/swift-package-manager-geniee-ios-sdk.git",
            from: "8.4.3"
        ),
        .package(
            url: "https://github.com/ironsource-mobile/Unity-Mediation-iAds-Swift-Package.git",
            exact: "9.4.1"
        )
    ],
    targets: [
        .target(
            name: "ironSourceMediationGenieeTarget",
            dependencies: [
                "ironSourceMediationGeniee",
                .product(name: "GNAdSDK", package: "swift-package-manager-geniee-ios-sdk"),
                .product(name: "UnityMediationSDK", package: "Unity-Mediation-iAds-Swift-Package")
            ],
            path: "Sources/ironSourceMediationGenieeTarget"
        ),
        .binaryTarget(
            name: "ironSourceMediationGeniee",
            url: "https://github.com/geniee-ssp/iron-source-ios-mediation-geniee/releases/download/9.4.100/ironSourceMediationGeniee.9.4.1.0.zip",
            checksum: "dae80f7c9c05bf8297b690b61744d03cbc64aa25e8347d205d5114972ecccc6a"
        )
    ]
)
