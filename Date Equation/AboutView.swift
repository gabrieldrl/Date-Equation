//
//  AboutView.swift
//  Date Equation
//
//  Created by Gabriel Lam on 15/02/2023.
//

import SwiftUI

struct AboutView: View {
    @State private var isShowingLog = false
    var body: some View {
        VStack {
            Text("Hello World")
                .fontWeight(.bold)
                .font(.title)
                .padding()
            Spacer()
            HStack {
                Button(action: {
                    isShowingLog = true
                }) {
                    Text("Release Log")
                }
                .buttonStyle(.bordered)
                .sheet(isPresented: $isShowingLog, content: {
                    InformationView()
                })
                .padding()
            }
        }
    }
}

struct InformationView: View {
    var body: some View {
        VStack {
            Text("General Information")
                .fontWeight(.bold)
                .font(.title)
                .padding()
            Spacer()
            VStack {
                HStack {
                    Text("GitHub Page:")
                }
                HStack {
                    Link("date-equation-app", destination: URL(string: "github.com/Gabrieldrlam/Date-Equation")!)
                }
            }
        }
    }
}

struct AboutView_Previews: PreviewProvider {
    static var previews: some View {
        AboutView()
    }
}
