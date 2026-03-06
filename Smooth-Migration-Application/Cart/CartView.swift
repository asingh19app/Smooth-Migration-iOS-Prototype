//
//  CartView.swift
//  Smooth Migration Application
//
//

import SwiftUI

struct CartView: View {
    @ObservedObject var cartManager: CartManager
    @State private var showChecklist = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.smoothBlue0, Color.smoothBlue6],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack {
                if cartManager.cartItems.isEmpty {
                    Spacer()
                    Text("Your cart is empty.")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(cartManager.cartItems, id: \.self) { service in
                                HStack {
                                    Text(service.name)
                                        .font(.headline)
                                        .foregroundColor(.black)

                                    Spacer()

                                    Button("Remove") {
                                        cartManager.removeFromCart(service)
                                    }
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(Color.red)
                                    .cornerRadius(8)
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                                .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                                .padding(.horizontal)
                            }
                        }
                        .padding(.top)
                    }
                }

                Spacer()

                Button("Checkout") {
                    showChecklist = true
                }
                .disabled(cartManager.cartItems.isEmpty)
                .frame(maxWidth: .infinity)
                .padding()
                .background(cartManager.cartItems.isEmpty ? Color.gray : Color.smoothBlue2)
                .foregroundColor(.white)
                .cornerRadius(10)
                .padding(.horizontal)

                .navigationDestination(isPresented: $showChecklist) {
                    ChecklistView(selectedServices: cartManager.cartItems)
                }
            }
        }
        .navigationTitle("Your Cart")
        .appToolbar()
    }
}
