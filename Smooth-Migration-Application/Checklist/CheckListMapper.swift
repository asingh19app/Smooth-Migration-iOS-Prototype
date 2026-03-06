//
//  CheckListMapper.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 5/6/25.
//


import Foundation

struct ChecklistMapper {
    
    // function to genderate checklist tasks based on sponsor cards
    static func getChecklistTasks(from services: [Service]) -> (
        preDeparture: [String],
        duringMigration: [String],
        postArrival: [String]
    ) {
        var pre: [String] = []
        var during: [String] = []
        var post: [String] = []

        for service in services {
            let serviceCategory = serviceCategoryFromSponsorName(service.name)
            
            switch serviceCategory {
                
            // Pre-Departure
            case "Realtor Locator":
                pre.append("Research housing options in your destination country")
            case "Mortgage Lender":
                pre.append("Get pre-approved for a mortgage or financing")
            case "International Transfers":
                pre.append("Set up international money transfer accounts")
            case "Car Sales":
                pre.append("Arrange to sell or ship your car before departure")

            // During Migration
            case "Mobile Phone Data":
                during.append("Purchase a mobile data plan upon arrival")
            case "Mobile Phone Provider":
                during.append("Choose a local phone provider and activate SIM")
            case "Banking Services":
                during.append("Open a local bank account with your ID documents")
            case "Insurance Travel Top Up":
                during.append("Verify or purchase travel insurance coverage")

            // Post-Arrival
            case "Insurance Tenant":
                post.append("Sign up for tenant or renters insurance")
            case "Insurance Pet":
                post.append("Register for pet insurance after arrival")
            case "Car Rentals":
                post.append("Book a rental vehicle for your first month")
            case "International Shipping":
                post.append("Track and confirm delivery of shipped belongings")

            default:
                break
            }
        }

        return (pre, during, post)
    }

    // help match sponsor category to name to use in function above
    private static func serviceCategoryFromSponsorName(_ name: String) -> String {
        switch name {
        // Pre-Departure Sponsors
        case "SMG":
            return "Realtor Locator"
        case "Smooth Migration Global":
            return "Mortgage Lender"
        case "Wise", "Remitly","XE":
            return "International Transfers"
        case "International Autosource":
            return "Car Sales"

        // During Sponsors
        case "Airalo e-sim":
            return "Mobile Phone Data"
        case "Boost Mobile", "Visible":
            return "Mobile Phone Provider"
        case "Chime Bank":
            return "Banking Services"
        case "Visitors Coverage":
            return "Insurance Travel Top Up"

        // Post-Arrival Sponsors
        case "Lemonade":
            return "Insurance Tenant"
        case "Figo Pet":
            return "Insurance Pet"
        case "Rencars.com":
            return "Car Rentals"
        case "Experts in Moving":
            return "International Shipping"

        // Default fallback
        default:
            return "Other"
        }
    }
}

