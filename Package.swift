// swift-tools-version: 6.0
import PackageDescription

// AppCore: pure logic, testable on Android (no Apple SDK needed).
// MyApp:   SwiftUI app, needs the iOS SDK. Excluded when CORE_ONLY=1.
let coreOnly = Context.environment["CORE_ONLY"] == "1"

var products: [Product] = []
var targets: [Target] = [
    .target(name: "AppCore"),
    .testTarget(name: "AppCoreTests", dependencies: ["AppCore"]),
]

if !coreOnly {
    products.append(.library(name: "MyApp", targets: ["MyApp"]))
    targets.append(.target(name: "MyApp", dependencies: ["AppCore"]))
}

let package = Package(
    name: "MyApp",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: products,
    targets: targets
)
