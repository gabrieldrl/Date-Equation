//
//  TodaySolution.swift
//  Date Equation
//
//  Created by Gabriel Lam on 05/03/2023.
//

import SwiftUI

struct TodaySolution: View {
    @State private var equals1 = false
    @State private var equals2 = false
    @State private var dateFormatter = DateFormatter()
    @State private var calendar = Calendar.current
    @State private var day1: Int = 0
    @State private var day2: Int = 0
    @State private var month1: Int = 0
    @State private var year1: Int = 0
    @State private var year2: Int = 0
    @State private var amountSol: Int = 0
    @State var beforecorrect = false
    @State var aftercorrect = false
    var body: some View {
        
        VStack {
            VStack {
                HStack {
                    VStack {
                        Button(action: {
                            let today = Date()
                            let components = calendar.dateComponents([.day, .month, .year], from: today)
                            day1 = components.day! / 10
                            day2 = components.day! % 10
                            month1 = components.month! % 10
                            year1 = (components.year! / 10) % 10
                            year2 = components.year! % 10
                        }) {
                            Text("Calculate")
                        }
                        .buttonStyle(.bordered)
                    }
                    HStack {
                        Text("(BIDMAS does not apply)")
                    }
                }
                Text("Currently, when dividing numbers the system will only take it in Int form.")
                    .padding()
            }
            
            
            
            VStack {
                List(generatePermutations().filter { permutation in
                    let count = permutation.filter { $0 == "=" }.count
                    let lastIndex = permutation.index(before: permutation.endIndex)
                    return count == 1 && permutation[lastIndex] != "="
                }, id: \.self) { permutation in
                    if let (before, after) = splitPermutation(permutation) {
                        HStack {
                            Text("\(before) = \(after)")
                                .background(foregroundColor(for: permutation))
                        }
                    }
                    
                }
            }
        }
    }
    
    func foregroundColor(for permutation: String) -> Color { // Make sure to ALWAYS return a colour
        guard let (before, after) = splitPermutation(permutation) else {
            return .primary
        }
        
        let firstValue = evaluateExpression(before)
        let secondValue = evaluateExpression(after)
        if firstValue == secondValue {
            if before.contains("/") || after.contains("/") {

                    let numbersb = before.split(separator: "/").compactMap { Int($0) }
                    let numbersa = after.split(separator: "/").compactMap { Int($0) }
                    // After Correct
                    
                    if numbersa.count == 1 || numbersa.count == 2 || numbersa.count == 3 || numbersa.count == 4 {
                        if year2 == 3 {
                            if year1/3 == 1 || year1/3 == 2 {
                                aftercorrect = true
                                return .yellow
                            }
                            return .red
                        }
                    }
                    
                    // Before correct
                    
                    if numbersb.count == 3 || numbersb.count == 4 {
                        if month1 == 1 {
                            beforecorrect = true
                            return .yellow
                        }
                        if month1 == 2 {
                            if day2/2 == 1 || day2/2 == 2 || day2/2 == 3 || day2/2 == 4 {
                                beforecorrect = true
                                return .yellow
                            }
                        }
                        if month1 == 3 { // <-- Current
                            if day2/3 == 1 || day2/3 == 2 || day2/3 == 3 {
                                beforecorrect = true
                                return .yellow
                            }
                        }
                        if month1 == 4 {
                            if day2/4 == 1 || day2/4 == 2 {
                                beforecorrect = true
                                return .yellow
                            }
                        }
                        if month1 == 5 {
                            if day2/5 == 1 {
                                beforecorrect = true
                                return .yellow
                            }
                        }
                    }

                    if beforecorrect == false {
                        return .cyan
                    }
                    
                    if beforecorrect == true && aftercorrect == true {
                        return .green
                    }
                
            }
            return .green
        } else {
            return .accentColor
        }
    }

    func generatePermutations() -> [String] {
        let numbers = [day1, day2, month1, year1, year2]
        let operators = ["+", "-", "*", "/", "="]
        var result: [String] = []
        for op1 in operators {
            for op2 in operators {
                for op3 in operators {
                    for op4 in operators {
                        let permutation = "\(numbers[0])\(op1)\(numbers[1])\(op2)\(numbers[2])\(op3)\(numbers[3])\(op4)\(numbers[4])"
                        result.append(permutation)
                    }
                }
            }
        }
        return result
    }
    
    func splitPermutation(_ permutation: String) -> (String, String)? {
        if let equalsIndex = permutation.firstIndex(of: "=") {
            let before = String(permutation.prefix(upTo: equalsIndex))
            let after = String(permutation.suffix(from: equalsIndex).dropFirst())
            return (before, after)
        }
        return nil
    }
    
    func evaluateExpression(_ expression: String) -> Double? {
        let expression = NSExpression(format: expression)
        return expression.expressionValue(with: nil, context: nil) as? Double
    }
}


struct TodaySolution_Previews: PreviewProvider {
    static var previews: some View {
        TodaySolution()
    }
}
