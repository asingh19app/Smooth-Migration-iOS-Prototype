//
//  UserProfileView.swift
//  Smooth Migration Application
//
//  Updated with UX/UI by Linauris Crescioni and backend logic by Adeshvir Dhanoa
//

import SwiftUI

struct UserProfileView: View {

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

                Text("Welcome, User")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                VStack(spacing: 16) {
                    NavigationLink(destination: ChecklistView(selectedServices: cartManager.cartItems)) {
                        profileButtonLabel("View Checklist", color: Color.smoothBlue3)
                    }

                    NavigationLink(destination: LandingPageView()) {
                        profileButtonLabel("Go to Dashboard", color: Color.smoothBlue2)
                    }
                }

                Spacer()

                Image("SmoothLogoWhite0")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .padding(.bottom, 10)
            }
            .padding()
        }
        .navigationTitle("User Profile")
    }

    private func profileButtonLabel(_ text: String, color: Color) -> some View {
        Text(text)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
            .padding()
            .background(color)
            .foregroundColor(.white)
            .cornerRadius(10)
    }
}

#Preview {
    NavigationStack {
        UserProfileView()
            .environmentObject(CartManager())
    }
}
