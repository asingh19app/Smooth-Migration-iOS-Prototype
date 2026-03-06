////
//  SponsorCardView.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 5/2/25.
//

import SwiftUI

struct SponsorCardView: View {
    let sponsor: Sponsor
    @EnvironmentObject var cartManager: CartManager

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Sponsor image/logo
            Image(sponsor.imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 120)
                .cornerRadius(10)

            // Sponsor name
            Text(sponsor.name)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.primary)

            // Sponsor description
            Text(sponsor.description)
                .font(.subheadline)
                .foregroundColor(.gray)
                .lineLimit(3)

            // Add/Remove button
            Button {
                let service = Service(name: sponsor.name)
                if cartManager.cartItems.contains(service) {
                    cartManager.removeFromCart(service)
                } else {
                    cartManager.addToCart(service)
                }
            } label: {
                Text(cartManager.cartItems.contains(Service(name: sponsor.name))
                     ? "Remove from Checklist" : "Add to Checklist")
                    .font(.footnote)
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(cartManager.cartItems.contains(Service(name: sponsor.name)) ? Color.red.opacity(0.8) : Color.smoothBlue0)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }

            // Learn More button
            Button(action: openLink) {
                Text("Learn More")
                    .font(.footnote).bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.smoothBlue2, lineWidth: 1.2)
                    )
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 4)
        )
    }

    // Opens sponsor's external link
    private func openLink() {
        guard let url = URL(string: sponsor.link) else { return }
        UIApplication.shared.open(url)
    }
}

    
