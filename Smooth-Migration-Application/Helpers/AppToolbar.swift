//
//  AppToolbar.swift
//  Smooth-Migration-Application
//

import SwiftUI

/// Reusable toolbar modifier that adds cart and profile navigation icons.
/// Replaces the duplicated toolbar code across 7+ views.
struct AppToolbar: ViewModifier {
    @EnvironmentObject var cartManager: CartManager

    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    NavigationLink(destination: CartView(cartManager: cartManager)) {
                        Image(systemName: "cart")
                            .foregroundColor(.white)
                    }
                    NavigationLink(destination: UserProfileView()) {
                        Image(systemName: "person.crop.circle")
                            .foregroundColor(.white)
                    }
                }
            }
    }
}

extension View {
    /// Adds the standard app toolbar with cart and profile icons.
    func appToolbar() -> some View {
        modifier(AppToolbar())
    }
}
