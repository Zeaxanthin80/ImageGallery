//
//  ImageGalleryApp.swift
//  ImageGallery
//
//  Created by user on 6/4/26.
//  Jose Marquez
//  https://developer.apple.com/tutorials/sample-apps/imagegallery

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            GridView()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(DataModel())
}
