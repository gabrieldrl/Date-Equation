//
//  AboutView.swift
//  Date Equation
//
//  Created by Gabriel Lam on 15/02/2023.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        
        VStack {
            HStack {
                VStack {
                    Text("General Information")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding()
                    Text("This app is in very early stages of development, thus please keep it updated to the latest version. If you encounter any unknown errors do report them.")
                }
            }
            .padding()
            Spacer()
            HStack {
                VStack {
                    Text("Known Issues and Bugs")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding()
                    HStack {
                        Text("Evaluate button will crash app")
                            .padding()
                        Text("I will fix that shortly...")
                            .padding()
                    }
                    HStack {
                        Text("General Instability")
                            .padding()
                        Text("This will also be fixed shortly...")
                            .padding()
                    }
                }
            }
            .padding()
            Spacer()
            HStack {
                VStack {
                    Text("Release Log and Future Updates")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding()
                    HStack {
                        Text("Add something to check if the numbers have been used in the correct order.")
                    }
                }
            }
            .padding()
        }
        
        
    }
}


struct AboutView_Previews: PreviewProvider {
    static var previews: some View {
        AboutView()
    }
}
