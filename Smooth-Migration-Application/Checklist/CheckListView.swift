//
//  ChecklistView.swift
//  Smooth-Migration-Application
//
//  Created by Adeshvir Dhanoa on 5/6/25.
//

import SwiftUI

struct ChecklistView: View {
    let selectedServices: [Service]

    // Static base tasks
    let staticPre = [
        "Secure visa and documents",
        "Book flight and arrange travel",
        "Arrange your first place to stay (temporary or permanent)",
        "Notify landlord or employer",
        "Make copies of important documents"
    ]
    let staticDuring = [
        "Register with local authorities",
        "Find nearby grocery stores",
        "Contact sponsor or support group"
    ]
    let staticPost = [
        "Apply for long-term housing",
        "Start job search / attend orientation",
        "Sign up for healthcare services",
        "Enroll in language or integration courses",
        "Join community or cultural groups"
    ]

    // controls expanded state of sections
    @State private var showPreDeparture = true
    @State private var showArrival = true
    @State private var showPostArrival = true

    // track completed tasks
    @State private var completedTasks: Set<String> = []

    var body: some View {
        // Avoid recomputation inside ForEach
        let dynamic = ChecklistMapper.getChecklistTasks(from: selectedServices)
        let mergedPre = staticPre + dynamic.preDeparture
        let mergedDuring = staticDuring + dynamic.duringMigration
        let mergedPost = staticPost + dynamic.postArrival

        ZStack {
                // Gradient background
                LinearGradient(
                    colors: [Color.smoothBlue0, Color.smoothBlue7],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        // Pre-Departure Section
                        DisclosureGroup(
                            isExpanded: $showPreDeparture,
                            content: {
                                ForEach(mergedPre, id: \.self) { task in checklistRow(task) }
                            },
                            label: {
                                Text("Pre-Departure")
                                    .foregroundColor(.white)
                                    .font(.headline)
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color.smoothBlue4)
                                    .cornerRadius(10)
                            }
                        )
                        .accentColor(.white)
                        .padding(.horizontal)

                        // Arrival Section
                        DisclosureGroup(
                            isExpanded: $showArrival,
                            content: {
                                ForEach(mergedDuring, id: \.self) { task in checklistRow(task) }
                            },
                            label: {
                                Text("Arrival")
                                    .foregroundColor(.white)
                                    .font(.headline)
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color.smoothBlue2)
                                    .cornerRadius(10)
                            }
                        )
                        .accentColor(.white)
                        .padding(.horizontal)

                        // Post-Arrival Section
                        DisclosureGroup(
                            isExpanded: $showPostArrival,
                            content: {
                                ForEach(mergedPost, id: \.self) { task in checklistRow(task) }
                            },
                            label: {
                                Text("Post-Arrival")
                                    .foregroundColor(.white)
                                    .font(.headline)
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color.smoothBlue1)
                                    .cornerRadius(10)
                            }
                        )
                        .accentColor(.white)
                        .padding(.horizontal)

                        Spacer(minLength: 30)
                    }
                }
        }
        .navigationTitle("Checklist")
    }

    // Reusable checklist row with tap-to-complete and dummy details
    @ViewBuilder
    func checklistRow(_ task: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    // Task title
                    Text(task)
                        .font(.headline)
                        .foregroundColor(.black)

                }

                Spacer()

                // Checkmark toggles completion state
                Image(systemName: completedTasks.contains(task) ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(completedTasks.contains(task) ? .smoothBlue4 : .gray)
                    .imageScale(.large)
                    .onTapGesture {
                        if completedTasks.contains(task) {
                            completedTasks.remove(task)
                        } else {
                            completedTasks.insert(task)
                        }
                    }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 1)
        }
        .padding(.vertical, 4)
    }
}

// Preview for layout testing
struct ChecklistView_Previews: PreviewProvider {
    static var previews: some View {
        ChecklistView(selectedServices: [
            Service(name: "Wise"),
            Service(name: "Chime Bank"),
            Service(name: "International Autosource")
        ])
    }
}
