import SwiftUI

struct DetailView: View {
    let item: Item

    var body: some View {
        Group {
            if let url = item.url {
                AsyncImage(url: url) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 10)
                } placeholder: {
                    ProgressView()
                }
            } else if let imageName = item.imageName {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .shadow(color: .black.opacity(0.5), radius: 16, x: 0, y: 8)
            } else {
                ContentUnavailableView("Image Unavailable", systemImage: "photo")
            }
        }
    }
}

struct ImageView_Previews: PreviewProvider {
    static var previews: some View {
        DetailView(item: Item(imageName: "robot 1"))
    }
}
