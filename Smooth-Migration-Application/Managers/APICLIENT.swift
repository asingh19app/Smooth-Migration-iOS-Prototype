//
//  APICLIENT.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 4/10/25.
//

import Foundation

/// Response model from the chatbot.
struct BotResponse: Codable {
    let reply: String
    let category: String?
    let action: String?
}

/// Local mock chatbot that guides users through relocation service categories
/// in a fixed sequence — no backend required.
struct APICLIENT {
    static let shared = APICLIENT()

    /// Ordered list of service categories the chatbot walks through.
    private let categories: [(snake: String, display: String)] = [
        ("realtor_locator",        "Realtor Locator"),
        ("mortgage_lender",        "Mortgage Lender"),
        ("mobile_phone_data",      "Mobile Phone Data"),
        ("mobile_phone_provider",  "Mobile Phone Provider"),
        ("banking_services",       "Banking Services"),
        ("insurance_travel_top_up","Insurance Travel Top Up"),
        ("insurance_pet",          "Insurance Pet"),
        ("car_sales",              "Car Sales"),
        ("car_rentals",            "Car Rentals"),
        ("international_transfers","International Transfers"),
        ("international_shipping", "International Shipping")
    ]

    /// Tracks the current position in the category sequence.
    /// Uses UserDefaults so state survives view re-creation.
    private var currentIndex: Int {
        get { UserDefaults.standard.integer(forKey: "chatbot_category_index") }
        nonmutating set { UserDefaults.standard.set(newValue, forKey: "chatbot_category_index") }
    }

    /// Sends a message and returns a mock chatbot response via the completion handler.
    func sendMessageToBot(message: String, completion: @escaping (BotResponse?) -> Void) {
        let trimmed = message.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        // If we've exhausted all categories, thank the user.
        guard currentIndex < categories.count else {
            completion(BotResponse(
                reply: "Thank you for using Smooth Migration! We've covered all the services we offer. Feel free to explore each category in the Services tab.",
                category: nil,
                action: nil
            ))
            return
        }

        let current = categories[currentIndex]

        // User said yes → show sponsors for this category
        if trimmed == "yes" || trimmed == "y" || trimmed == "sure" || trimmed == "yeah" {
            let response = BotResponse(
                reply: "Great! Here are your sponsor options for \(current.display).",
                category: current.snake,
                action: "show_sponsors"
            )
            currentIndex += 1
            completion(response)
            return
        }

        // User said no → skip to the next category
        if trimmed == "no" || trimmed == "n" || trimmed == "nah" || trimmed == "skip" {
            currentIndex += 1
            if currentIndex < categories.count {
                let next = categories[currentIndex]
                completion(BotResponse(
                    reply: "No problem! How about \(next.display)? This service can help make your transition smoother. Would you like to see sponsors?",
                    category: next.snake,
                    action: "present_category"
                ))
            } else {
                completion(BotResponse(
                    reply: "That covers all of our services! Feel free to explore them anytime from the Services tab. Welcome to your new home!",
                    category: nil,
                    action: nil
                ))
            }
            return
        }

        // First message or any other input → present the current category
        completion(BotResponse(
            reply: "Welcome to Smooth Migration! I'm here to help you with your relocation. Let's start with \(current.display) — would you like to see sponsors for this service?",
            category: current.snake,
            action: "present_category"
        ))
    }

    /// Resets the chatbot conversation to the beginning.
    func resetConversation() {
        UserDefaults.standard.set(0, forKey: "chatbot_category_index")
    }
}
