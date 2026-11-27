import SwiftUI

struct DemoDetailView: View {
    let demo: DemoCase

    var body: some View {
        switch demo {
        case .basic: BasicSheetDemo()
        case .item: ItemSheetDemo()
        case .dismiss: DismissSheetDemo()
        case .detents: DetentsDemo()
        case .customHeights: CustomHeightsDemo()
        case .selectedDetent: SelectedDetentDemo()
        case .background: BackgroundDemo()
        case .cornerRadius: CornerRadiusDemo()
        case .backgroundInteraction: BackgroundInteractionDemo()
        case .interactiveDismiss: InteractiveDismissDemo()
        case .fullScreenCover: FullScreenCoverDemo()
        case .popover: PopoverDemo()
        case .inspector: InspectorDemo()
        case .zoom: ZoomTransitionDemo()
        case .sizing: SizingDemo()
        case .contentInteraction: ContentInteractionDemo()
        case .stacked: StackedSheetsDemo()
        }
    }
}
