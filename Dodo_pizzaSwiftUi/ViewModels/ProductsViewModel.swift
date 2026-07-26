import SwiftUI
@MainActor
final class ProductsViewModel: ObservableObject {

    @Published var products: [Product] = []
    @Published var banners: [Product] = []
    @Published var stories: [Story] = []
    @Published var categories: [Category] = []
    @Published var isLoading = false
    @Published var error: Error?

    private let productsService: ProductsServiceProtocol
    private let bannersService: BannersServiceProtocol
    private let storiesService: StoriesServiceProtocol
    private let categoriesService: CategoriesServiceProtocol

    init(
        productsService: ProductsServiceProtocol,
        bannersService: BannersServiceProtocol,
        storiesService: StoriesServiceProtocol,
        categoriesService: CategoriesServiceProtocol
    ) {
        self.productsService = productsService
        self.bannersService = bannersService
        self.storiesService = storiesService
        self.categoriesService = categoriesService
    }

    func loadProducts() async {
        isLoading = true

        do {
            async let fetchedProducts = productsService.fetchProducts()
            async let fetchedBanners = bannersService.fetchBanners()
            async let fetchedStories = storiesService.fetchStories()
            async let fetchedCategories = categoriesService.fetchCategories()
            products = try await fetchedProducts
            banners = try await fetchedBanners
            stories = try await fetchedStories
            categories = try await fetchedCategories
        } catch {
            self.error = error
        }

        isLoading = false
    }
}
