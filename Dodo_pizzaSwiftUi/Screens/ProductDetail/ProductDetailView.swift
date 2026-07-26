import SwiftUI

struct ProductDetailView: View {

    let product: Product

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                Image(product.image)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .frame(height: 250)

                Text(product.name)
                    .font(.largeTitle)
                    .bold()

                Text(product.detail)
                    .font(.body)

                HStack {
                    Text("\(product.price) ₽")
                        .font(.title)
                        .bold()

                    Text("\(product.oldPrice) ₽")
                        .foregroundStyle(.gray)
                        .strikethrough()
                }

                Spacer()
            }
            .padding()
        }
        .safeAreaInset(edge: .bottom) {
                        Button {
                            // Действие
                            print("Оформить заказ")
                        } label: {
                            Text("Оформить за 500 ₽")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .background(Color.orange)
                                .clipShape(RoundedRectangle(cornerRadius: 25))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial)
                    }
        .navigationTitle(product.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
    }
    
}
