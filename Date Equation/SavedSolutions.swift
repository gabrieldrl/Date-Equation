//
//  SavedSolutions.swift
//  Date Equation
//
//  Created by Gabriel Lam on 19/02/2023.
//

import SwiftUI

struct SavedSolutions: View {
    
    var body: some View {
        HStack {
            Text("Saved Solutions")
                .fontWeight(.bold)
            Text("[In-Progress]")
                .foregroundColor(.gray)
        }
    }
}

struct SavedSolutions_Previews: PreviewProvider {
    static var previews: some View {
        SavedSolutions()
    }
}
