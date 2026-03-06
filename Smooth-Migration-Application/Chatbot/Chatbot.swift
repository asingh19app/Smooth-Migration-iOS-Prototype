//
//  Chatbot.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 4/16/25.
//

import SwiftUI

// custom message structure for the chat
struct Message: Identifiable {
    // id lets SwiftUI track each messages
    let id = UUID()
    // message content
    let content: String
    // lets us know if message was from user(true) or AI(false)
    let isUser: Bool
}

struct ChatbotView: View {
    // access to shared cart
    @EnvironmentObject var cartManager: CartManager

    // tracks what user types
    @State private var inputText = ""

    // stores the full chat history, starting with empty chat
    @State private var messages: [Message] = []

    @State private var path = NavigationPath()

    @State private var showSponsorPrompt = false
    @State private var suggestedCategory: ServiceCategory?
    @State private var navigateToCategory: String?
    @State private var isWaitingForResponse = false

    @Environment(\.dismiss) var dismiss

    // errorMessage: stores error messages to display
    @State private var errorMessage: String?

    var body: some View {
        ZStack {
                // Gradient background for smooth design
                LinearGradient(
                    colors: [Color.smoothBlue0, Color.smoothBlue9],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 20) {
                    // header
                    Text("Gemini AI Assistant")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)

                    // Scrollview to loop through all the messages
                    // styles user text differently from AI text
                    // keeps convo visible even after navigating back and forth
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(messages) { message in
                                HStack {
                                    if message.isUser {
                                        Spacer()
                                        Text(message.content)
                                            .padding()
                                            .background(Color.white.opacity(0.9))
                                            .cornerRadius(10)
                                            .foregroundColor(.black)
                                    } else {
                                        Text(message.content)
                                            .padding()
                                            .background(Color.smoothBlue2.opacity(0.8))
                                            .cornerRadius(10)
                                            .foregroundColor(.white)
                                        Spacer()
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding(.top)
                    }

                    // where user types messages
                    HStack {
                        TextField("Type your message", text: $inputText)
                            .textFieldStyle(.roundedBorder)
                            .padding(.leading)
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(10)

                        // send message button
                        Button(action: {
                            // prevent sending if input is blank or only spaces
                            guard !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }

                            let userMessage = inputText
                            inputText = ""
                            messages.append(Message(content: userMessage, isUser: true))
                            isWaitingForResponse = true

                            APICLIENT.shared.sendMessageToBot(message: userMessage) { response in
                                DispatchQueue.main.async {
                                    isWaitingForResponse = false
                                    // add Gemini's response to chat
                                    if let response = response {
                                        messages.append(Message(content: response.reply, isUser: false))

                                        // If Gemini suggests sponsors, store the category and trigger the alert
                                        if response.action == "show_sponsors",
                                           let snake = response.category,
                                           let enumCategory = ServiceCategory(snakeCase: snake) {
                                            suggestedCategory = enumCategory
                                            showSponsorPrompt = true
                                        }
                                    } else {
                                        // fallback response if API fails
                                        messages.append(Message(content: "AI failed to respond", isUser: false))
                                    }
                                }
                            }
                        }) {
                            Image(systemName: "paperplane.fill")
                                .foregroundColor(.white)
                                .padding()
                                .background(isWaitingForResponse ? Color.gray : Color.smoothBlue2)
                                .clipShape(Circle())
                        }
                        .disabled(isWaitingForResponse)
                    }
                    .padding(.horizontal)

                    if isWaitingForResponse {
                        HStack {
                            ProgressView()
                                .tint(.white)
                            Text("Thinking...")
                                .foregroundColor(.white.opacity(0.7))
                                .font(.caption)
                        }
                    }

                    // error message handling
                    if let errorMessage = errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                            .padding(.top)
                    }
                }
                .padding()
            }

            // sponsor popup alert
            .alert("View Sponsors?", isPresented: $showSponsorPrompt) {
                Button("Yes") {
                    if let category = suggestedCategory {
                        navigateToCategory = category.rawValue
                    }
                }
                Button("No", role: .cancel) {}
            } message: {
                Text("Would you like to view sponsors for this category?")
            }

            // updated navigation that triggers from popup
            .navigationDestination(item: $navigateToCategory) { categoryRaw in
                if let svc = ServiceCategory(rawValue: categoryRaw) {
                    SponsorListView(service: svc)
                        .environmentObject(cartManager)
                } else {
                    Text("Category not found")
                }
            }

        .appToolbar()
    }
}

#Preview {
    ChatbotView()
        .environmentObject(CartManager())
}

