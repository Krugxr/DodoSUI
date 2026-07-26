import SwiftUI

struct ProductsScreenView: View {

    @StateObject private var viewModel = ProductsViewModel(
        productsService: ProductsService(),
        bannersService: BannersService(),
        storiesService: StoriesService(),
        categoriesService: CategoriesService()
    )

    private var hasHeaderContent: Bool {
        !viewModel.stories.isEmpty
        || !viewModel.banners.isEmpty
        || !viewModel.categories.isEmpty
    }

    var body: some View {
        NavigationStack {
            List {
                if hasHeaderContent {
                    Section {
                        VStack(spacing: 8) {
                            if !viewModel.stories.isEmpty {
                                StoriesCarouselView(stories: viewModel.stories)
                            }
                            
                            if !viewModel.banners.isEmpty && !viewModel.categories.isEmpty {
                                Text("Часто заказывают")
                                    .font(.title3.bold())
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, 16)
                            }
                            
                            if !viewModel.banners.isEmpty {
                                BannersCarouselView(banners: viewModel.banners)
                            }

                            

                            if !viewModel.categories.isEmpty {
                                CategoriesCarouselView(categories: viewModel.categories)
                            }
                        }
                        .padding(.bottom, 4)
                    }
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                }

                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(viewModel.products) { product in
                            NavigationLink {
                                ProductDetailView(product: product)
                            } label: {
                                ProductRowView(product: product)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

            }
            .listStyle(.plain)
            .listSectionSpacing(8)
            .contentMargins(.vertical, 0, for: .scrollContent)
            .toolbar(.hidden, for: .navigationBar)
            .task {
                await viewModel.loadProducts()
            }
        }
    }
}
