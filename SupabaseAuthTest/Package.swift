// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SupabaseAuthTest",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "SupabaseAuthTest",
            targets: ["SupabaseAuthTest"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/supabase/supabase-swift.git", from: "2.5.0")
    ],
    targets: [
        .target(
            name: "SupabaseAuthTest",
            dependencies: [
                .product(name: "Supabase", package: "supabase-swift")
            ]
        ),
        .testTarget(
            name: "SupabaseAuthTestTests",
            dependencies: ["SupabaseAuthTest"]
        ),
    ]
)
