import SwiftUI

struct ColumnStepper: View {
    let title: String
    let range: ClosedRange<Int>
    @Binding var columns: [GridItem]

    @State private var count: Int = 0

    init(title: String, range: ClosedRange<Int>, columns: Binding<[GridItem]>) {
        self.title = title
        self.range = range
        self._columns = columns
        // Initialize _count from the current columns count
        self._count = State(initialValue: max(range.lowerBound, min(range.upperBound, columns.wrappedValue.count)))
    }

    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            Stepper(value: Binding(
                get: { count },
                set: { newValue in
                    let clamped = max(range.lowerBound, min(range.upperBound, newValue))
                    count = clamped
                    columns = Array(repeating: GridItem(.flexible()), count: clamped)
                }
            ), in: range) {
                Text("\(count)")
                    .monospacedDigit()
                    .frame(width: 28, alignment: .trailing)
            }
            .accessibilityLabel("Number of columns")
        }
        .onChange(of: columns.count) { _, newCount in
            // Keep local count in sync if external binding changes
            let clamped = max(range.lowerBound, min(range.upperBound, newCount))
            if clamped != count {
                count = clamped
            }
        }
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    StatefulPreviewWrapper(Array(repeating: GridItem(.flexible()), count: 3)) { binding in
        ColumnStepper(title: "Columns", range: 1...8, columns: binding)
            .padding()
    }
}

// Helper to preview bindings easily
struct StatefulPreviewWrapper<Value, Content: View>: View {
    @State private var value: Value
    private let content: (Binding<Value>) -> Content

    init(_ initialValue: Value, @ViewBuilder content: @escaping (Binding<Value>) -> Content) {
        _value = State(initialValue: initialValue)
        self.content = content
    }

    var body: some View {
        content($value)
    }
}
