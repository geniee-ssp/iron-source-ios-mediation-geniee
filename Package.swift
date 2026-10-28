// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ironSourceMediationGeniee",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "ironSourceMediationGeniee",
            targets: ["ironSourceMediationGenieeTarget"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/geniee-ssp/swift-package-manager-geniee-ios-sdk.git",
            from: "8.5.1"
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
            url: "https://github.com/geniee-ssp/iron-source-ios-mediation-geniee/releases/download/9.4.101/ironSourceMediationGeniee.9.4.1.1.zip",
            checksum: "d6a15649dfd84f5c70cf0e3a6b04ce1dd4822d1bdf16c10a59a1cd1f38849e67"
        )
    ]
)
