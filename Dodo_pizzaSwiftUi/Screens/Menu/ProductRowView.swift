import SwiftUI

struct ProductRowView: View {

    let product: Product

    var body: some View {
        HStack(alignment: .top, spacing: 12) {

            Image(product.image)
                .resizable()
                .scaledToFit()
                .frame(width: 90, height: 90)

            VStack(alignment: .leading, spacing: 6) {

                Text(product.name)
                    .font(.headline)

                Text(product.detail)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 8) {
                    Text("\(product.price) ₽")
                        .font(.title3.bold())

                    Text("\(product.oldPrice) ₽")
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                        .strikethrough()
                }
            }

            Spacer()
        }
        .padding(.vertical, 8)
    }
}
