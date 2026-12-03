// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "RichEditorView",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "RichEditorView", targets: ["RichEditorView"])
    ],
    targets: [
        .target(
            name: "RichEditorView",
            path: "RichEditorView",
            exclude: ["Info.plist"],
            sources: ["Classes"],
            // Processed resources are flattened into the bundle root, matching
            // the CocoaPods layout the code expects (e.g. rich_editor.html next
            // to rich_editor.js).
            resources: [
                .process("Assets/editor"),
                .process("Assets/icons")
            ]
        )
    ],
    swiftLanguageVersions: [.v5]
)
