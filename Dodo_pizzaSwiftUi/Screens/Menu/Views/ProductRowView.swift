import SwiftUICore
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
        .padding(12)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
        .shadow(
            color: .black.opacity(0.06),
            radius: 8,
            x: 0,
            y: 3
        )
        .padding(.horizontal, 0)
        .padding(.vertical, 6)
    }
}
