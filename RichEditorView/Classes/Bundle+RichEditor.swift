//
//  Bundle+RichEditor.swift
//  RichEditorView
//

import Foundation

extension Bundle {
    /// The bundle holding the editor's HTML, JavaScript, CSS and toolbar icons.
    /// Swift Package Manager puts resources in a separate bundle; CocoaPods puts
    /// them in the framework itself.
    static var richEditor: Bundle {
        #if SWIFT_PACKAGE
        return .module
        #else
        return Bundle(for: RichEditorView.self)
        #endif
    }
}
