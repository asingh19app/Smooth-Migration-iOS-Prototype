//
//  ContactFormView.swift
//  Smooth Migration Application
//
//  Merged and finalized by Adeshvir Dhanoa & Linauris Crescioni
//

import SwiftUI

struct ContactFormView: View {

    @EnvironmentObject var cartManager: CartManager

    // Input fields
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var contactNumber = ""
    @State private var email = ""
    @State private var message = ""

    // Subject field
    @State private var selectedSubject: String = "General Inquiry"
    let subjectOptions = ["General Inquiry", "Support", "Feedback", "Other"]

    // UI State
    @State private var showSuccessMessage = false
    @State private var showValidationError = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.smoothBlue0, Color.smoothBlue6],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Any question? Message us!")
                            .foregroundColor(.gray)
                            .font(.headline)

                        // Name Fields
                        Group {
                            Text("First Name")
                                .fontWeight(.semibold)
                            TextField("", text: $firstName)
                                .padding(.bottom, 5)
                                .overlay(Rectangle().frame(height: 1).foregroundColor(.gray), alignment: .bottom)

                            Text("Last Name")
                                .fontWeight(.semibold)
                            TextField("", text: $lastName)
                                .padding(.bottom, 5)
                                .overlay(Rectangle().frame(height: 1).foregroundColor(.gray), alignment: .bottom)
                        }

                        // Contact
                        Group {
                            Text("Contact Number")
                                .fontWeight(.semibold)
                            TextField("", text: $contactNumber)
                                .keyboardType(.phonePad)
                                .padding(.bottom, 5)
                                .overlay(Rectangle().frame(height: 1).foregroundColor(.gray), alignment: .bottom)

                            Text("Email")
                                .fontWeight(.semibold)
                            TextField("", text: $email)
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                                .textContentType(.emailAddress)
                                .padding(.bottom, 5)
                                .overlay(Rectangle().frame(height: 1).foregroundColor(.gray), alignment: .bottom)
                        }

                        // Subject
                        Text("Subject")
                            .fontWeight(.semibold)
                        Picker("Subject", selection: $selectedSubject) {
                            ForEach(subjectOptions, id: \.self) { option in
                                Text(option).tag(option)
                            }
                        }
                        .pickerStyle(.segmented)

                        // Message
                        Text("Message")
                            .fontWeight(.semibold)
                        TextEditor(text: $message)
                            .frame(height: 120)
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray, lineWidth: 1))
                            .onChange(of: message) { oldValue, newValue in
                                if newValue.count > ValidationManager.maxMessageLength {
                                    message = String(newValue.prefix(ValidationManager.maxMessageLength))
                                }
                            }
                        Text("\(message.count)/\(ValidationManager.maxMessageLength)")
                            .font(.caption)
                            .foregroundColor(message.count > ValidationManager.maxMessageLength - 100 ? .red : .gray)
                            .frame(maxWidth: .infinity, alignment: .trailing)

                        // Validation error
                        if showValidationError {
                            Text("Please fill in all required fields correctly.")
                                .foregroundColor(.red)
                                .font(.subheadline)
                        }

                        // Submit button (static — shows success without writing to database)
                        Button("Send Message") {
                            let isValid = ValidationManager.isValidName(firstName)
                                && ValidationManager.isValidName(lastName)
                                && ValidationManager.isValidEmail(email)
                                && !message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                                && (contactNumber.isEmpty || ValidationManager.isValidPhone(contactNumber))

                            if !isValid {
                                showValidationError = true
                                return
                            }

                            showSuccessMessage = true
                            showValidationError = false

                            firstName = ""
                            lastName = ""
                            contactNumber = ""
                            email = ""
                            message = ""
                            selectedSubject = "General Inquiry"

                            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                showSuccessMessage = false
                            }
                        }
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            (ValidationManager.isValidName(firstName)
                             && ValidationManager.isValidName(lastName)
                             && ValidationManager.isValidEmail(email)
                             && !message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                            ? Color.smoothBlue0 : Color.gray
                        )
                        .foregroundColor(.white)
                        .cornerRadius(30)

                        // Confirmation
                        if showSuccessMessage {
                            Text("Message sent!")
                                .foregroundColor(.green)
                                .font(.subheadline)
                                .transition(.opacity)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(radius: 4)
                    .padding()

                    Spacer()
                }
            }
            .navigationTitle("Contact Page")
            .appToolbar()
        }
    }
}

#Preview {
    NavigationStack {
        ContactFormView()
            .environmentObject(CartManager())
    }
}
