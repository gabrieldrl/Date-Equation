//
//  HomeView.swift
//  Date Equation
//
//  Created by Gabriel Lam on 12/02/2023.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack {
            NavigationView {
                List {
                    if #available(iOS 16.0, *) {
                        Text("Date Equation Game")
                            .padding()
                            .font(.largeTitle)
                            .fontWeight(.bold)
                    } else {
                        // Fallback on earlier versions
                        Text("Date Equation Game")
                            .padding()
                            .font(.largeTitle)
                    }
                    
                    NavigationLink {
                        ContentView()
                            .navigationTitle("Play")
                    } label: {
                        HStack {
                            Text("Play")
                            Text("[Completed]")
                                .foregroundColor(.green)
                            Spacer()
                            Image(systemName: "gamecontroller")
                        }
                    }
                    NavigationLink {
                        AboutView()
                            .navigationTitle("About and Updates")
                    } label: {
                        HStack{
                            Text("About and Updates")
                            Text("[In-Progress]")
                                .foregroundColor(.gray)
                            Spacer()
                            Image(systemName: "info.circle")
                        }
                    }
                    NavigationLink {
                        HowToPlay()
                            .navigationTitle("How To Pay")
                    } label: {
                        HStack {
                            Text("How To Play")
                            Text("[Completed]")
                                .foregroundColor(.green)
                            Spacer()
                            Image(systemName: "questionmark.circle")
                        }
                    }
                    NavigationLink {
                        SavedSolutions()
                            .navigationTitle("Saved Solutions")
                    } label: {
                        HStack {
                            Text("Saved Solutions")
                            Text("[In-Progress]")
                                .foregroundColor(.gray)
                            Spacer()
                            Image(systemName: "externaldrive.badge.checkmark")
                        }
                    }
                    NavigationLink {
                        YesterdaySolution()
                            .navigationTitle("Yesterday's Solution")
                    } label: {
                        HStack {
                            Text("Yesterday's Solution")
                            Text("[In-Progress]")
                                .foregroundColor(.gray)
                            Spacer()
                            Image(systemName: "calendar")
                        }
                    }
                    NavigationLink {
                        TodaySolution()
                            .navigationTitle("Today's Solution")
                    } label: {
                        HStack {
                            Text("Today's Solution")
                            Text("[In-Progress]")
                                .foregroundColor(.gray)
                            Spacer()
                            Image(systemName: "calendar")
                        }
                    }
                    NavigationLink {
                        CustomSolution()
                            .navigationTitle("Custom Solution")
                    } label: {
                        HStack {
                            Text("Custom Solution")
                            Text("[In-Progress]")
                                .foregroundColor(.gray)
                            Spacer()
                            Image(systemName: "calendar")
                        }
                    }
                    NavigationLink {
                        TriSqrNumbers()
                            .navigationTitle("Triangle Square Numbers")
                    } label: {
                        HStack {
                            Text("Triangle Square Numbers")
                            Text("[In-Progress]")
                                .foregroundColor(.gray)
                            Spacer()
                        }
                    }
                }

            }
            HStack {
                Text("Version:")
                Text("0.5")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Gabriel Lam")
            }
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
