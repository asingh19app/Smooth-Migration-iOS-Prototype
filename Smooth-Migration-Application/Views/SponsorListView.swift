//
//  SponsorListView.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 4/24/25.
//

import SwiftUI

struct SponsorListView: View {
    let service: ServiceCategory
    @State private var sponsors: [Sponsor] = []
    @EnvironmentObject var cartManager: CartManager

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.smoothBlue0, Color.smoothBlue6],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            if sponsors.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "building.2.crop.circle")
                        .font(.system(size: 48))
                        .foregroundColor(.white.opacity(0.6))
                    Text("No sponsors available yet")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.8))
                    Text("Check back soon for \(service.rawValue) partners.")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.6))
                }
            } else {
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(sponsors) { sponsor in
                            SponsorCardView(sponsor: sponsor)
                                .environmentObject(cartManager)
                                .padding(.horizontal)
                        }
                    }
                    .padding(.vertical)
                }
            }
        }
        .navigationTitle(service.rawValue)
        .onAppear(perform: loadSponsors)
        .appToolbar()
    }

    // Load sponsors based on selected service
    private func loadSponsors() {
        switch service {
        case .realtorLocator:
            sponsors = RealtorSponsors.list
        case .mortgageLender:
            sponsors = MortgageSponsors.list
        case .mobilePhoneData:
            sponsors = MobileDataSponsors.list
        case .mobilePhoneProvider:
            sponsors = MobileProviders.list
        case .bankingServices:
            sponsors = BankingSponsors.list
        case .insuranceTravel:
            sponsors = TravelInsuranceSponsors.list
        case .insuranceTenant:
            sponsors = TenantInsuranceSponsors.list
        case .insurancePet:
            sponsors = PetInsuranceSponsors.list
        case .carSales:
            sponsors = CarSalesSponsors.list
        case .carRentals:
            sponsors = CarRentalSponsors.list
        case .internationalTransfers:
            sponsors = TransferSponsors.list
        case .internationalShipping:
            sponsors = ShippingSponsors.list
        }
    }
}

#Preview {
    SponsorListView(service: .bankingServices)
        .environmentObject(CartManager())
}






