//
//  ContentView.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 3/8/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var cartManager = CartManager()

    var body: some View {
        NavigationStack {
            LandingPageView()
        }
        .environmentObject(cartManager)
    }
}

#Preview {
    ContentView()
}
