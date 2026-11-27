import SwiftUI

/// Every sheet presentation style showcased by the app.
/// The raw value doubles as the launch argument (`-demo <rawValue>`) used to jump
/// straight into a screen when capturing screenshots. Add `-present` to open the
/// sheet as soon as the screen appears.
enum DemoCase: String, CaseIterable, Identifiable, Hashable {
    case basic
    case item
    case dismiss
    case detents
    case customHeights
    case selectedDetent
    case background
    case cornerRadius
    case backgroundInteraction
    case interactiveDismiss
    case fullScreenCover
    case popover
    case inspector
    case zoom
    case sizing
    case contentInteraction
    case stacked

    var id: Self { self }

    var title: String {
        switch self {
        case .basic: "Basic Sheet"
        case .item: "Item-Driven Sheet"
        case .dismiss: "Dismiss from Inside"
        case .detents: "Medium & Large Detents"
        case .customHeights: "Custom Heights"
        case .selectedDetent: "Selected Detent & Drag Indicator"
        case .background: "Presentation Background"
        case .cornerRadius: "Corner Radius"
        case .backgroundInteraction: "Background Interaction"
        case .interactiveDismiss: "Prevent Swipe to Dismiss"
        case .fullScreenCover: "Full Screen Cover"
        case .popover: "Popover on iPhone"
        case .inspector: "Inspector"
        case .zoom: "Zoom Transition"
        case .sizing: "Presentation Sizing & Self-Sizing"
        case .contentInteraction: "Content Interaction"
        case .stacked: "Stacked Sheets"
        }
    }

    var summary: String {
        switch self {
        case .basic:
            "A Bool binding drives the sheet. Set it to true to present, and SwiftUI sets it back to false on dismiss."
        case .item:
            "sheet(item:) presents when the optional becomes non-nil and passes the value into the sheet."
        case .dismiss:
            "Read @Environment(\\.dismiss) inside the sheet to close it from a button."
        case .detents:
            "presentationDetents([.medium, .large]) lets the sheet rest at half height and expand to full height."
        case .customHeights:
            "Use .height(_:) for a fixed point size and .fraction(_:) for a share of the screen."
        case .selectedDetent:
            "Pass a selection binding to read or change the current detent, and show the grabber with presentationDragIndicator."
        case .background:
            "presentationBackground accepts a material, a color or any view, such as a gradient."
        case .cornerRadius:
            "presentationCornerRadius sets the radius of the sheet's top corners."
        case .backgroundInteraction:
            "presentationBackgroundInteraction keeps the view behind the sheet usable, like Apple Maps."
        case .interactiveDismiss:
            "interactiveDismissDisabled blocks the swipe down while there are unsaved changes."
        case .fullScreenCover:
            "fullScreenCover covers the whole screen and can't be swiped away. Compare it with a sheet."
        case .popover:
            "A popover turns into a sheet on iPhone. presentationCompactAdaptation(.popover) keeps it a real popover."
        case .inspector:
            "inspector shows a trailing column on iPad and Mac and becomes a sheet on iPhone."
        case .zoom:
            "matchedTransitionSource with navigationTransition(.zoom) grows the sheet out of the view you tapped."
        case .sizing:
            "presentationSizing picks .form, .page or .fitted sizes on iPad. A self-sizing sheet measures its content and uses that height as its detent."
        case .contentInteraction:
            "presentationContentInteraction(.scrolls) makes a swipe scroll the content before it resizes the sheet."
        case .stacked:
            "A sheet can present another sheet. Each one stacks on top of the last."
        }
    }

    var symbol: String {
        switch self {
        case .basic: "rectangle.bottomhalf.inset.filled"
        case .item: "list.bullet.rectangle"
        case .dismiss: "xmark.circle"
        case .detents: "rectangle.split.1x2"
        case .customHeights: "ruler"
        case .selectedDetent: "arrow.up.and.down.text.horizontal"
        case .background: "paintbrush"
        case .cornerRadius: "app.badge"
        case .backgroundInteraction: "map"
        case .interactiveDismiss: "hand.raised"
        case .fullScreenCover: "rectangle.inset.filled"
        case .popover: "bubble.middle.top"
        case .inspector: "sidebar.trailing"
        case .zoom: "plus.magnifyingglass"
        case .sizing: "ipad"
        case .contentInteraction: "scroll"
        case .stacked: "square.stack"
        }
    }

    var minimumOS: String {
        switch self {
        case .basic, .item: "iOS 13+"
        case .fullScreenCover: "iOS 14+"
        case .dismiss, .interactiveDismiss: "iOS 15+"
        case .detents, .customHeights, .selectedDetent, .stacked: "iOS 16+"
        case .background, .cornerRadius, .backgroundInteraction, .popover, .contentInteraction: "iOS 16.4+"
        case .inspector: "iOS 17+"
        case .zoom, .sizing: "iOS 18+"
        }
    }

    static let groups: [(String, [DemoCase])] = [
        ("Fundamentals", [.basic, .item, .dismiss]),
        ("Sizing & Detents", [.detents, .customHeights, .selectedDetent]),
        ("Styling & Interaction", [.background, .cornerRadius, .backgroundInteraction, .interactiveDismiss]),
        ("Advanced", [.fullScreenCover, .popover, .inspector, .zoom]),
        ("Bonus", [.sizing, .contentInteraction, .stacked]),
    ]

    static var fromLaunchArguments: DemoCase? {
        let args = ProcessInfo.processInfo.arguments
        guard let index = args.firstIndex(of: "-demo"), index + 1 < args.count else { return nil }
        return DemoCase(rawValue: args[index + 1])
    }

    /// `-present` opens the demo's sheet on launch, for screenshots.
    static var autoPresent: Bool {
        ProcessInfo.processInfo.arguments.contains("-present")
    }
}
