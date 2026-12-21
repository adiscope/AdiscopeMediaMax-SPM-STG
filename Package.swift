// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AdiscopeMediaMax",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "AdiscopeMediaMax",
            targets: ["AdiscopeMediaMaxTarget"]
        ),
    ],
    traits: [
        .trait(name: "MaxBidMachine", description: "AppLovin MAX BidMachine 비더"),
        .trait(name: "MaxBigoAds", description: "AppLovin MAX BigoAds 비더"),
        .trait(name: "MaxChartboost", description: "AppLovin MAX Chartboost 비더"),
        .trait(name: "MaxFyber", description: "AppLovin MAX Fyber 비더"),
        .trait(name: "MaxGoogle", description: "AppLovin MAX Google 비더"),
        .trait(name: "MaxGoogleAdsManager", description: "AppLovin MAX GoogleAdsManager 비더"),
        .trait(name: "MaxInMobi", description: "AppLovin MAX InMobi 비더"),
        .trait(name: "MaxLiftoff", description: "AppLovin MAX Liftoff 비더"),
        .trait(name: "MaxLine", description: "AppLovin MAX Line 비더"),
        .trait(name: "MaxMeta", description: "AppLovin MAX Meta 비더"),
        .trait(name: "MaxMintegral", description: "AppLovin MAX Mintegral 비더"),
        .trait(name: "MaxMoloco", description: "AppLovin MAX Moloco 비더"),
        .trait(name: "MaxOgury", description: "AppLovin MAX Ogury 비더"),
        .trait(name: "MaxPangle", description: "AppLovin MAX Pangle 비더"),
        .trait(name: "MaxPubMatic", description: "AppLovin MAX PubMatic 비더"),
        .trait(name: "MaxUnityAds", description: "AppLovin MAX UnityAds 비더"),
        .default(enabledTraits: [
            "MaxBidMachine",
            "MaxBigoAds",
            "MaxChartboost",
            "MaxFyber",
            "MaxGoogle",
            "MaxGoogleAdsManager",
            "MaxInMobi",
            "MaxLiftoff",
            "MaxLine",
            "MaxMeta",
            "MaxMintegral",
            "MaxMoloco",
            "MaxOgury",
            "MaxPangle",
            "MaxPubMatic",
            "MaxUnityAds",
        ]),
    ],
    dependencies: [
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", exact: "13.7.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-BidMachine.git", exact: "308020000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-BigoAds.git", exact: "6020000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Chartboost.git", exact: "9140200.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Fyber.git", exact: "8050200.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Google.git", exact: "13130000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-GoogleAdsManager.git", exact: "13130000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-InMobi.git", exact: "11050000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Liftoff.git", exact: "7080000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Line.git", exact: "3010102.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Meta.git", exact: "6220100.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Mintegral.git", exact: "801090000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Moloco.git", exact: "4120000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Ogury.git", exact: "5040000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Pangle.git", exact: "805000500.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-PubMatic.git", exact: "5050000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-UnityAds.git", exact: "4220000.0.0"),
    ],
    targets: [
        .target(
            name: "AdiscopeMediaMaxTarget",
            dependencies: [
                .target(name: "AdiscopeMediaMax"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
                .product(name: "AppLovinMediationBidMachineAdapter", package: "AppLovin-MAX-Swift-Package-BidMachine", condition: .when(traits: ["MaxBidMachine"])),
                .product(name: "AppLovinMediationBigoAdsAdapter", package: "AppLovin-MAX-Swift-Package-BigoAds", condition: .when(traits: ["MaxBigoAds"])),
                .product(name: "AppLovinMediationChartboostAdapter", package: "AppLovin-MAX-Swift-Package-Chartboost", condition: .when(traits: ["MaxChartboost"])),
                .product(name: "AppLovinMediationFyberAdapter", package: "AppLovin-MAX-Swift-Package-Fyber", condition: .when(traits: ["MaxFyber"])),
                .product(name: "AppLovinMediationGoogleAdapter", package: "AppLovin-MAX-Swift-Package-Google", condition: .when(traits: ["MaxGoogle"])),
                .product(name: "AppLovinMediationGoogleAdManagerAdapter", package: "AppLovin-MAX-Swift-Package-GoogleAdsManager", condition: .when(traits: ["MaxGoogleAdsManager"])),
                .product(name: "AppLovinMediationInMobiAdapter", package: "AppLovin-MAX-Swift-Package-InMobi", condition: .when(traits: ["MaxInMobi"])),
                .product(name: "AppLovinMediationVungleAdapter", package: "AppLovin-MAX-Swift-Package-Liftoff", condition: .when(traits: ["MaxLiftoff"])),
                .product(name: "AppLovinMediationLineAdapter", package: "AppLovin-MAX-Swift-Package-Line", condition: .when(traits: ["MaxLine"])),
                .product(name: "AppLovinMediationFacebookAdapter", package: "AppLovin-MAX-Swift-Package-Meta", condition: .when(traits: ["MaxMeta"])),
                .product(name: "AppLovinMediationMintegralAdapter", package: "AppLovin-MAX-Swift-Package-Mintegral", condition: .when(traits: ["MaxMintegral"])),
                .product(name: "AppLovinMediationMolocoAdapter", package: "AppLovin-MAX-Swift-Package-Moloco", condition: .when(traits: ["MaxMoloco"])),
                .product(name: "AppLovinMediationOguryPresageAdapter", package: "AppLovin-MAX-Swift-Package-Ogury", condition: .when(traits: ["MaxOgury"])),
                .product(name: "AppLovinMediationByteDanceAdapter", package: "AppLovin-MAX-Swift-Package-Pangle", condition: .when(traits: ["MaxPangle"])),
                .product(name: "AppLovinMediationPubMaticAdapter", package: "AppLovin-MAX-Swift-Package-PubMatic", condition: .when(traits: ["MaxPubMatic"])),
                .product(name: "AppLovinMediationUnityAdsAdapter", package: "AppLovin-MAX-Swift-Package-UnityAds", condition: .when(traits: ["MaxUnityAds"])),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "AdiscopeMediaMax",
            url: "https://github.com/adiscope/AdiscopeMediaMax-SPM-STG/releases/download/5.7.0-rc.2/AdiscopeMediaMax.xcframework.zip",
            checksum: "e38fc2957a8ac305046da43adbce42e44cc1210d5107d62f7fb1d82f239421c3"
        ),
    ]
)
