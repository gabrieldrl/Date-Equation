//
//  CustomSolution.swift
//  Date Equation
//
//  Created by Gabriel Lam on 10/03/2023.
//

import SwiftUI

struct CustomSolution: View {
    @State private var yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Date())!
    @State private var dateFormatter = DateFormatter()
    @State private var calendar = Calendar.current
    @State private var day1: Int = 0
    @State private var day2: Int = 0
    @State private var month1: Int = 0
    @State private var year1: Int = 0
    @State private var year2: Int = 0
    @State var red = false
    @State var beforecorrect = false
    @State var aftercorrect = false
    @State private var isShowingDateInput = false
        @State private var dateValues = DateValues()
        @State private var calculatedResult = ""
    var body: some View {
        
        VStack {
            VStack {
                HStack {
                    HStack {
                        Button(action: {
//                            let components = calendar.dateComponents([.day, .month, .year], from: yesterday)
//                            let day1 = dateValues.day1.wrappedValue
//                            let day2 = dateValues.day2.wrappedValue
//                            let month1 = dateValues.month1.wrappedValue
//                            let year1 = dateValues.year1.wrappedValue
//                            let year2 = dateValues.year2.wrappedValue
                            isShowingDateInput = true
                        }) {
                            Text("Edit Values")
                        }
                        .buttonStyle(.bordered)
                        .sheet(isPresented: $isShowingDateInput, content: {
                            DateInputView(dateValues: $dateValues, isPresented: $isShowingDateInput)
                        })
                        .padding()
                        Button(action: {
                            day1 = dateValues.day1
                            day2 = dateValues.day2
                            month1 = dateValues.month1
                            year1 = dateValues.year1
                            year2 = dateValues.year2
                        }) {
                            Text("Calculate")
                        }
                        .buttonStyle(.borderedProminent)
                        .padding()
                    }
                }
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
    
    // TODO: [] - Add the rest of the month IF statements
    
    func foregroundColor(for permutation: String) -> Color { // Make sure to ALWAYS return a colour
        guard let (before, after) = splitPermutation(permutation) else {
            return .primary
        }
        
        let firstValue = evaluateExpression(before)
        let secondValue = evaluateExpression(after)
//        return firstValue == secondValue ? .green : .accentColor <--- OLD
        if firstValue == secondValue {
            if before.contains("/") || after.contains("/") {

                    let numbersb = before.split(separator: "/").compactMap { Int($0) }
                    let numbersa = after.split(separator: "/").compactMap { Int($0) }
                    
                // Year1/Year2
                
                if year1 == 2 {
                    if year2/2 != 1 {
                        return .red
                    }
                }
                    
                    // Before correct
                    
//                if numbersb.count == 2 {
////                    if day1 == 1 { // Day is between 10 and 19
//////                        if 1/day2 == 0 || 1/day2 == 1 {
//////                            let numb2 = true
//////                            return .yellow
//////                        }
////                        return .brown
////                    }
//                    if day2 == 1 {
//                        return .brown
//                    }
//                    if day2 == 2 {
//                        if day1/2 == 1 {
//                            return .brown
//                        }
//                    }
//                }
            
                if numbersb.count == 3 || numbersb.count == 4 {
                    if month1 == 1 {
                        let numb34 = true
//                        beforecorrect = true
                        return .yellow
                    }
                    if month1 == 2 {
                        if day2/2 == 1 || day2/2 == 2 || day2/2 == 3 || day2/2 == 4 {
                            let numb34 = true
//                            beforecorrect = true
                            return .yellow
                        }
                    }
                    if month1 == 3 {
                        if day2/3 == 1 || day2/3 == 2 || day2/3 == 3 {
                            let numb34 = true
//                            beforecorrect = true
                            return .yellow
                        }
                    }
                    if month1 == 4 { // <-- Current
                        if day2/4 == 1 || day2/4 == 2 {
                            let numb34 = true
//                            beforecorrect = true
                            return .yellow
                        }
                    }
                    if month1 == 5 {
                        if day2/5 == 1 {
                            let numb34 = true
//                            beforecorrect = true
                            return .yellow
                        }
                    }
                    if month1 == 6 {
                        if day2/6 == 1 {
                            let numb34 = true
//                            beforecorrect = true
                            return .yellow
                        }
                    }
                }
                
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

//                        let count = permutation.filter { $0 == "=" }.count <--- OLD
//                        let lastIndex = permutation.index(before: permutation.endIndex)
//                        if count == 1 && permutation[lastIndex] != "=" {
//                            if let (before, after) = splitPermutation(permutation) {
//                                let firstValue = evaluateExpression(before)
//                                let secondValue = evaluateExpression(after)
//                                if firstValue == secondValue {
//                                    // SwiftUI - Print this in a list and highlight it green
//                                } else {
//                                    // SwiftUI - Prin this in a list
//                                }
//                            }
//                        }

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

struct DateInputView: View {
    @Binding var dateValues: DateValues
    @Binding var isPresented: Bool

    var body: some View {
        VStack {
            Stepper("Day 1: \(dateValues.day1)", value: $dateValues.day1.animation(), in: 0...31)
            Stepper("Day 2: \(dateValues.day2)", value: $dateValues.day2.animation(), in: 0...31)
            Stepper("Month 1: \(dateValues.month1)", value: $dateValues.month1.animation(), in: 0...12)
            Stepper("Year 1: \(dateValues.year1)", value: $dateValues.year1.animation(), in: 0...99)
            Stepper("Year 2: \(dateValues.year2)", value: $dateValues.year2.animation(), in: 0...99)

            Button(action: {
                isPresented = false
            }) {
                Text("Done")
            }
            .buttonStyle(.bordered)
            .padding()
        }
    }
}

struct DateValues {
    var day1 = 0
    var day2 = 0
    var month1 = 0
    var year1 = 0
    var year2 = 0
}


struct CustomSolution_Previews: PreviewProvider {
    static var previews: some View {
        CustomSolution()
    }
}
