//
//  Sponsor.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 5/2/25.
//

import SwiftUI

struct Sponsor: Identifiable {
    let id = UUID()                    // Unique ID for each sponsor
    let name: String                  // Sponsor's name
    let imageName: String             // Asset image name
    let category: String              // Service category
    let description: String           // Sponsor description
    let link: String                  // Redirect URL
}


