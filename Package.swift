// swift-tools-version: 5.9
// Almee3Kit — الكود المشترك بين تطبيقات عبدالله اللميع (almee3.com)
import PackageDescription

let package = Package(
    name: "Almee3Kit",
    defaultLocalization: "ar",
    platforms: [.iOS(.v16), .tvOS(.v16)],
    products: [
        .library(name: "Almee3Kit", targets: ["Almee3Kit"])
    ],
    targets: [
        .target(
            name: "Almee3Kit",
            resources: [.process("Resources")]
        )
    ]
)
