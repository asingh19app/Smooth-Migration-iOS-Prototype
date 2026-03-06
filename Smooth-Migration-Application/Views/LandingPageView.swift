//
//  LandingPageView.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 4/27/25.
//  UI/UX updated by Linauris Crescioni and Taina Bennett on 5/9/25
//

import SwiftUI

struct LandingPageView: View {
    @EnvironmentObject var cartManager: CartManager

    @State private var showWelcome = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.smoothBlue7, Color.smoothBlue0],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {
                Spacer()

                Text("Hello, User")
                    .font(.system(size: 35, weight: .bold))
                    .foregroundColor(Color.white)
                    .multilineTextAlignment(.center)
                    .opacity(showWelcome ? 1 : 0)
                    .offset(y: showWelcome ? 0 : 20)
                    .animation(.easeOut(duration: 0.8), value: showWelcome)
                    .onAppear {
                        showWelcome = true
                    }

                NavigationLink(destination: ChatbotView()) {
                    Text("Need help with your migration?\nChat with our AI assistant!")
                        .multilineTextAlignment(.center)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.smoothBlue0)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }

                NavigationLink(destination: ServicesView()) {
                    Text("Explore Services")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.smoothBlue2)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }

                NavigationLink(destination: ContactFormView()) {
                    Text("Contact Support")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.smoothBlue4)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }

                Spacer()

                Image("SmoothLogoWhite0")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 130, height: 130)

                Spacer()
            }
        }
        .navigationTitle("Dashboard")
        .appToolbar()
    }
}

#Preview {
    NavigationStack {
        LandingPageView()
            .environmentObject(CartManager())
    }
}
