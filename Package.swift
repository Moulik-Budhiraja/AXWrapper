// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let approachableConcurrencySettings: [SwiftSetting] = [
    .enableExperimentalFeature("StrictConcurrency"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .defaultIsolation(MainActor.self),
]

let package = Package(
    name: "AXWrapper",
    platforms: [
        .macOS(.v14),
    ],
    products: [
        .library(name: "AXWrapper", targets: ["AXWrapper"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "AXWrapper",
            dependencies: [],
            path: "Sources/AXWrapper",
            sources: [
                "Core/AXApp.swift",
                "Core/AXError+Extensions.swift",
                "Core/AXError+StringConversion.swift",
                "Core/AXObserverCenter.swift",
                "Core/AXPermissionHelpers.swift",
                "Core/AXUIElement+Static.swift",
                "Core/AXValue+Extensions.swift",
                "Core/AccessibilityConstants.swift",
                "Core/AccessibilityError.swift",
                "Core/AnyCodable.swift",
                "Core/Attribute.swift",
                "Core/AttributeValue.swift",
                "Core/CFConstants.swift",
                "Core/Element+Actions.swift",
                "Core/Element+ConvenienceAttributes.swift",
                "Core/Element+Description.swift",
                "Core/Element+Hierarchy.swift",
                "Core/Element+ParameterizedAttributes.swift",
                "Core/Element+Properties.swift",
                "Core/Element+TextAttributes.swift",
                "Core/Element+TypeChecking.swift",
                "Core/Element+TypeConversion.swift",
                "Core/Element.swift",
                "Core/NotificationTypes.swift",
                "Core/NotificationWatcher.swift",
                "Core/ObserverHelpers.swift",
                "Core/ObserverTypes.swift",
                "Core/ValueFormatOption.swift",
                "Logging/AXLogEntry.swift",
                "Logging/GlobalAXLogger.swift",
                "Logging/LoggingExtensions.swift",
                "Logging/LoggingHelpers.swift",
                "Utils/AXObserverManager.swift",
                "Utils/String+HelperExtensions.swift",
                "Values/ValueCasters.swift",
                "Values/ValueUnwrapper.swift",
            ],
            swiftSettings: approachableConcurrencySettings
        ),
    ],
    swiftLanguageModes: [.v6]
)
