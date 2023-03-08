//
//  TodaySolution.swift
//  Date Equation
//
//  Created by Gabriel Lam on 05/03/2023.
//

import SwiftUI

struct TodaySolution: View {
//    @State private var permutaion: String = "PERMUTATIONS HERE"
    @State private var equals1 = false
    @State private var equals2 = false
    @State private var yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Date())!
    @State private var dateFormatter = DateFormatter()
    @State private var calendar = Calendar.current
    @State private var day1: Int = 0
    @State private var day2: Int = 0
    @State private var month1: Int = 0
    @State private var year1: Int = 0
    @State private var year2: Int = 0
    @State private var amountSol: Int = 0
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
                        if let firstValue = evaluateExpression(before), let secondValue = evaluateExpression(after) {
                            if firstValue == secondValue {
                                HStack {
                                    Text("\(before) = \(after)")
                                        .bold()
                                        .italic()
                                        .background(Color(.systemGreen))
                                }
                            } else {
                                HStack {
                                    Text("\(before) = \(after)")
                                }
                            }
                        }
                    }
                }
            }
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
