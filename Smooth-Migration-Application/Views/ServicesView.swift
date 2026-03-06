//
//  ServicesView.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 5/2/25.
//

import SwiftUI

enum ServiceCategory: String, CaseIterable, Identifiable {
    case realtorLocator        = "Realtor Locator"
    case mortgageLender        = "Mortgage Lender"
    case mobilePhoneData       = "Mobile Phone Data"
    case mobilePhoneProvider   = "Mobile Phone Provider"
    case bankingServices       = "Banking Services"
    case insuranceTravel       = "Insurance Travel Top Up"
    case insuranceTenant       = "Insurance Tenant"
    case insurancePet          = "Insurance Pet"
    case carSales              = "Car Sales"
    case carRentals            = "Car Rentals"
    case internationalTransfers = "International Transfers"
    case internationalShipping  = "International Shipping"

    var id: String { rawValue }
}

struct ServicesView: View {
    // access shared cart manager
    @EnvironmentObject var cartManager: CartManager

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.smoothBlue0, Color.smoothBlue7],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 16) {
                Spacer()
                List(ServiceCategory.allCases) { category in
                    NavigationLink(destination: SponsorListView(service: category)) {
                        Text(category.rawValue)
                            .padding(.vertical, 10)
                            .font(.headline)
                    }
                    .listRowBackground(Color.white.opacity(0.9))
                }
                .scrollContentBackground(.hidden)
                .background(Color.clear)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal)
            }
        }
        .navigationTitle("Explore Services")
        .appToolbar()
    }
}

// snake case initializer
extension ServiceCategory {
    init?(snakeCase: String) {
        switch snakeCase {
        case "realtor_locator":              self = .realtorLocator
        case "mortgage_lender":              self = .mortgageLender
        case "mobile_phone_data":            self = .mobilePhoneData
        case "mobile_phone_provider":        self = .mobilePhoneProvider
        case "banking_services":             self = .bankingServices
        case "insurance_travel_top_up":      self = .insuranceTravel
        case "insurance_pet":                self = .insurancePet
        case "car_sales":                    self = .carSales
        case "car_rentals":                  self = .carRentals
        case "international_transfers":      self = .internationalTransfers
        case "international_shipping":       self = .internationalShipping
        default:                             return nil
        }
    }
}

#Preview {
    ServicesView()
        .environmentObject(CartManager())
}
