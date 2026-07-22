import SwiftUI

struct BannersCarouselView: View {

    let banners: [Product]

    var body: some View {
        GeometryReader { geometry in
            let cellWidth = geometry.size.width * 0.7

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(banners) { banner in
                        NavigationLink {
                            ProductDetailView(product: banner)
                        } label: {
                            ProductRowView(product: banner)
                                .frame(width: cellWidth)
                                .padding(12)
                                .background(Color(.secondarySystemGroupedBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
        .frame(height: 150)
    }
}
