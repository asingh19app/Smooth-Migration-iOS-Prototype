//  CartManager.swift

import Foundation
import Combine

class CartManager: ObservableObject {
    @Published var cartItems: [Service] = []

    func addToCart(_ service: Service) {
        if !cartItems.contains(service) {
            cartItems.append(service)
        }
    }

    func removeFromCart(_ service: Service) {
        cartItems.removeAll { $0 == service }
    }
}
