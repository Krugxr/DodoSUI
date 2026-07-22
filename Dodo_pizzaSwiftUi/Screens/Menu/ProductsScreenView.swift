import SwiftUI

struct ProductsScreenView: View {
    
    @StateObject private var viewModel =
    ProductsViewModel(service: ProductsService())
    
    var body: some View {
        NavigationStack {
            List(viewModel.products) { product in
                NavigationLink {
                    ProductDetailView(product: product)
                } label: {
                    ProductRowView(product: product)
                }
            }
            
            .navigationTitle("Пицца")
            .task {
                await viewModel.loadProducts()
            }
            
        }
    }
}
