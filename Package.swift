// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WhatsAppWebhook",
    platforms: [.macOS(.v13), .iOS(.v16)],
    products: [
        .library(name: "WhatsAppWebhook", targets: ["WhatsAppWebhook"])
    ],
    targets: [
        .target(name: "WhatsAppWebhook"),
        .testTarget(name: "WhatsAppWebhookTests", dependencies: ["WhatsAppWebhook"])
    ]
)
