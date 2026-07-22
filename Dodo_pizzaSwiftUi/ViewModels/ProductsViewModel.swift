import SwiftUI
@MainActor
final class ProductsViewModel: ObservableObject {

    @Published var products: [Product] = []
    @Published var banners: [Product] = []
    @Published var isLoading = false
    @Published var error: Error?

    private let productsService: ProductsServiceProtocol
    private let bannersService: BannersServiceProtocol

    init(
        productsService: ProductsServiceProtocol,
        bannersService: BannersServiceProtocol
    ) {
        self.productsService = productsService
        self.bannersService = bannersService
    }

    func loadProducts() async {
        isLoading = true

        do {
            async let fetchedProducts = productsService.fetchProducts()
            async let fetchedBanners = bannersService.fetchBanners()
            products = try await fetchedProducts
            banners = try await fetchedBanners
        } catch {
            self.error = error
        }

        isLoading = false
    }
}
