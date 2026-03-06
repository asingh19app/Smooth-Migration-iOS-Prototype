//
//  ValidationManager.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 4/17/25.
//

// Apple Foundation module, used for email regex matching
import Foundation

// function to check if user entered email matches regex format
// utility struct to create static functions
struct ValidationManager {
    /// Maximum character length for free-text message fields.
    static let maxMessageLength = 2000

    /// Validates email format against a standard regex pattern.
    static func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", emailRegEx).evaluate(with: email)
    }

    /// Validates password strength: 8+ chars, upper + lower + digit + special.
    static func isStrongPassword(_ password: String) -> Bool {
        let passwordRegEx = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[!@#$&*]).{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegEx).evaluate(with: password)
    }

    /// Validates a phone number: 7–15 digits, optional leading +, spaces/dashes allowed.
    static func isValidPhone(_ phone: String) -> Bool {
        let digitsOnly = phone.filter { $0.isNumber }
        return digitsOnly.count >= 7 && digitsOnly.count <= 15
    }

    /// Validates a name: trimmed, at least 2 characters.
    static func isValidName(_ name: String) -> Bool {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.count >= 2
    }
}


