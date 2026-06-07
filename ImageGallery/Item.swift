//
//  Item.swift
//  ImageGallery
//
//  Created by user on 6/4/26.
//  

import Foundation

struct Item: Identifiable, Hashable {
    let id: UUID
    let url: URL?
    let imageName: String?

    init(url: URL) {
        self.id = UUID()
        self.url = url
        self.imageName = nil
    }

    init(imageName: String) {
        self.id = UUID()
        self.url = nil
        self.imageName = imageName
    }
}
