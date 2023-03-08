//
//  HowToPlay.swift
//  Date Equation
//
//  Created by Gabriel Lam on 15/02/2023.
//

import SwiftUI

struct HowToPlay: View {
    var body: some View {
        VStack {
            List {
                Text("Using today's date you must make two expression equal")
                Text("The numbers must be used in the correct order")
                Text("To switch to the other side of the equals sign, click the Equals button at the bottom of the screen")
                Text("When you believe the two expressions are equal, click the Evaluate button at the bottom of the screen")
            }
        }
    }
}

struct HowToPlay_Previews: PreviewProvider {
    static var previews: some View {
        HowToPlay()
    }
}
