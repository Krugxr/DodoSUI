import SwiftUI

struct ProductsScreenView: View {
    
    @StateObject private var viewModel = ProductsViewModel(
        productsService: ProductsService(),
        bannersService: BannersService()
    )

    var body: some View {
        NavigationStack {
            List {
                if !viewModel.banners.isEmpty {
                    Section {
                        BannersCarouselView(banners: viewModel.banners)
                    }
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                }

                Section {
                    ForEach(viewModel.products) { product in
                        NavigationLink {
                            ProductDetailView(product: product)
                        } label: {
                            ProductRowView(product: product)
                        }
                    }
                }
            }

            .navigationTitle("Пицца")
            .task {
                await viewModel.loadProducts()
            }

        }
    }
}
