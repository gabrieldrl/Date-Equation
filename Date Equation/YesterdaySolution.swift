//
//  YesterdaySolution.swift
//  Date Equation
//
//  Created by Gabriel Lam on 21/02/2023.
//

import SwiftUI

struct YesterdaySolution: View {
    @State private var yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Date())!
    @State private var dateFormatter = DateFormatter()
    @State private var calendar = Calendar.current
    @State private var day1: Int = 0
    @State private var day2: Int = 0
    @State private var month1: Int = 0
    @State private var year1: Int = 0
    @State private var year2: Int = 0
    @State var red = false
    var body: some View {
        
        VStack {
            VStack {
                HStack {
                    VStack {
                        Button(action: {
                            let components = calendar.dateComponents([.day, .month, .year], from: yesterday)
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
                Text("Currently, when dividing numbers the system will only take it in Int form, not Float.")
                    .padding()
            }
            
            
            
            VStack {
                
                // numbers.count -> How many numbers on the before side of the equals sign; numbers[0] & [1] -> array values
                
                List(generatePermutations().filter { permutation in
                    let count = permutation.filter { $0 == "=" }.count
                    let lastIndex = permutation.index(before: permutation.endIndex)
                    return count == 1 && permutation[lastIndex] != "="
                }, id: \.self) { permutation in
                    if let (before, after) = splitPermutation(permutation) {
//                        let firstValue = evaluateExpression(before)
//                        let secondValue = evaluateExpression(after)
//                        if firstValue == secondValue {
//                            if before.contains("/") {
//                                let numbers = before.split(separator: "/").compactMap { Int($0) }
//                                if numbers.count >= 2 && numbers[1] == 7 && numbers[2] == 3 {
//                                    HStack {
//                                        Text("\(before) = \(after)")
//                                            .bold()
//                                            .italic()
//                                            .background(Color(.red))
//                                    }
//                                }
//                            }
//                            HStack {
//                                Text("\(before) = \(after)")
//                                    .bold()
//                                    .italic()
//                                    .background(Color(.systemGreen))
//                            }
//                        } else {
//                            HStack {
//                                Text("\(before) = \(after)")
//                            }
//                        }
                        HStack {
                            Text("\(before) = \(after)")
                                .background(foregroundColor(for: permutation))
                        }
                    }
                    
                }
                

                

            }
        }
    }
    
    func foregroundColor(for permutation: String) -> Color {
        guard let (before, after) = splitPermutation(permutation) else {
            return .primary
        }
        
        let firstValue = evaluateExpression(before)
        let secondValue = evaluateExpression(after)
//        return firstValue == secondValue ? .green : .accentColor
        if firstValue == secondValue {
            return .green
        } else {
            return .accentColor
        }
    } // Has to return colour outside of if statement

    func generatePermutations() -> [String] {
        let numbers = [day1, day2, month1, year1, year2]
        let operators = ["+", "-", "*", "/", "="]
        var result: [String] = []
        for op1 in operators {
            for op2 in operators {
                for op3 in operators {
                    for op4 in operators {
                        let permutation = "\(numbers[0])\(op1)\(numbers[1])\(op2)\(numbers[2])\(op3)\(numbers[3])\(op4)\(numbers[4])"

                        let count = permutation.filter { $0 == "=" }.count
                        let lastIndex = permutation.index(before: permutation.endIndex)
                        if count == 1 && permutation[lastIndex] != "=" {
                            if let (before, after) = splitPermutation(permutation) {
                                let firstValue = evaluateExpression(before)
                                let secondValue = evaluateExpression(after)
                                if firstValue == secondValue {
                                    // SwiftUI - Print this in a list and highlight it green
                                } else {
                                    // SwiftUI - Prin this in a list
                                }
                            }
                        }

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


struct YesterdaySolution_Previews: PreviewProvider {
    static var previews: some View {
        YesterdaySolution()
    }
}
