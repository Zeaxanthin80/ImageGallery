//
//  GridView.swift
//  ImageGallery
//
//  Created by user on 6/4/26.
//


import SwiftUI

struct GridView: View {
    @EnvironmentObject var dataModel: DataModel

    @State private var columns: [GridItem] = Array(repeating: GridItem(.flexible()), count: 3)
    @State private var isShowingPhotoPicker = false

    private let spacing: CGFloat = 8
    private let horizontalPadding: CGFloat = 16

    var body: some View {
        GeometryReader { proxy in
            let itemSize = gridItemSize(for: proxy.size.width)

            ScrollView {
                VStack(spacing: 12) {
                    ColumnStepper(title: "Columns", range: 1...6, columns: $columns)

                    LazyVGrid(columns: columns, spacing: spacing) {
                        ForEach(dataModel.items) { item in
                            NavigationLink {
                                DetailView(item: item)
                            } label: {
                                GridItemView(size: itemSize, item: item)
                            }
                            .buttonStyle(.plain)
                        }

                    }
                    
                }

                .padding(.horizontal, horizontalPadding)
                .padding(.top, 12)
            }
        }
        .navigationTitle("Image Gallery")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isShowingPhotoPicker = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $isShowingPhotoPicker) {
            PhotoPicker()
                .environmentObject(dataModel)
        }
    }

    private func gridItemSize(for width: CGFloat) -> Double {
        let columnCount = max(columns.count, 1)
        let totalSpacing = spacing * CGFloat(columnCount - 1)
        let available = max(width - totalSpacing - (horizontalPadding * 2), 0)
        return Double(available / CGFloat(columnCount))
    }
}

#Preview {
    NavigationStack {
        GridView()
            .environmentObject(DataModel())
    }
}
