import SwiftUI


struct GridItemView: View {
    let size: Double
    let item: Item


    var body: some View {
        let cornerRadius: CGFloat = 8

        ZStack(alignment: .topTrailing) {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.5), radius: 3, x: 0, y: 3)

            Group {
                if let url = item.url {
                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                } else if let imageName = item.imageName {
                    Image(imageName)
                        .resizable()
                        .scaledToFill()
                } else {
                    Color.secondary.opacity(0.2)
                }
            }
            .frame(width: size, height: size)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            
        }
        
        .frame(width: size, height: size)
    }
}


struct GridItemView_Previews: PreviewProvider {
    static var previews: some View {
        GridItemView(size: 50, item: Item(imageName: "robot 1"))
    }
}
