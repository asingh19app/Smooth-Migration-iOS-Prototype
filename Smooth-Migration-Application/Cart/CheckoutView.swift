//
//  CheckoutView.swift
//  Smooth Migration Application
//

import SwiftUI

/// Summary view shown after the user taps "Checkout" from the cart.
/// Displays the selected services and navigates to the full checklist.
struct CheckoutView: View {
    @EnvironmentObject var cartManager: CartManager

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.smoothBlue0, Color.smoothBlue6],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 64))
                    .foregroundColor(.green)

                Text("You're All Set!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Text("Your selected services have been added to your migration checklist.")
                    .font(.body)
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)

                VStack(alignment: .leading, spacing: 8) {
                    ForEach(cartManager.cartItems, id: \.self) { service in
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Text(service.name)
                                .foregroundColor(.white)
                        }
                    }
                }
                .padding()
                .background(Color.white.opacity(0.15))
                .cornerRadius(12)

                NavigationLink(destination: ChecklistView(selectedServices: cartManager.cartItems)) {
                    Text("View Your Checklist")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.smoothBlue2)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)

                Spacer()
            }
        }
        .navigationTitle("Checkout")
        .appToolbar()
    }
}

#Preview {
    NavigationStack {
        CheckoutView()
            .environmentObject(CartManager())
    }
}
