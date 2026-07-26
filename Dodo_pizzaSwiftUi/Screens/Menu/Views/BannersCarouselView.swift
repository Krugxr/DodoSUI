import SwiftUI

struct BannerCellView: View {

    let product: Product
    let width: CGFloat

    var body: some View {
        HStack(spacing: 10) {
            Image(product.image)
                .resizable()
                .scaledToFill()
                .frame(width: 72, height: 72)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.headline)
                    .lineLimit(2)

                Text(product.detail)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                Text("\(product.price) ₽")
                    .font(.title3.bold())
            }

            Spacer(minLength: 0)
        }
        .padding(10)
        .frame(width: width, height: 92)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        )
        .shadow(
            color: .black.opacity(0.08),
            radius: 6,
            x: 0,
            y: 2
        )
    }
}

struct BannersCarouselView: View {

    let banners: [Product]

    var body: some View {
        GeometryReader { geometry in
            let cellWidth = geometry.size.width * 0.7

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(banners) { banner in
                        NavigationLink {
                            ProductDetailView(product: banner)
                        } label: {
                            BannerCellView(product: banner, width: cellWidth)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
        .frame(height: 92)
    }
}
