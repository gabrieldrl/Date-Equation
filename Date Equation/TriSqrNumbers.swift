//
//  TriSqrNumbers.swift
//  Date Equation
//
//  Created by Gabriel Lam on 11/03/2023.
//

import SwiftUI

struct TriSqrNumbers: View {
    @State private var limit: Int = 1
    @State private var triangleNumbers: [Int] = []
    @State private var highlightedNumbers: [Int] = []
    @State private var trisqNumbers: [Int] = []
    @State private var showingList: Bool = false
    
    private func calculateTriangleNumbers() {
        var result: [Int] = []
        var sum = 0
        for i in 1...limit {
            sum += i
            result.append(sum)
        }
        triangleNumbers = result
        highlightedNumbers = triangleNumbers.filter { number in
            let squareRoot = Int(Double(number).squareRoot())
            return squareRoot * squareRoot == number
        }
        trisqNumbers = highlightedNumbers
            .filter { number in
                let squareRoot = Int(Double(number).squareRoot())
                let triangularRoot = Int(Double(number * 2).squareRoot())
                return squareRoot * squareRoot == number && triangularRoot * (triangularRoot + 1) == number * 2
            }
        showingList = true
    }
    
    var body: some View {
        VStack {
            Text("Calculate Triangle and Square Numbers")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.bottom, 20)
            TextField("Enter limit", value: $limit, formatter: NumberFormatter())
                .padding()
                .font(.title)
            Button("Calculate") {
                calculateTriangleNumbers()
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 20)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding(.top, 20)
            .sheet(isPresented: $showingList, content: {
                VStack {
                    List(triangleNumbers, id: \.self) { number in
                        let isHighlighted = highlightedNumbers.contains(number)
                        Text("\(number)")
                            .background(isHighlighted ? .red : .accentColor)
                    }
                    if !trisqNumbers.isEmpty {
                        Text("Trisq Numbers: \(trisqNumbers.map(String.init).joined(separator: ", "))")
                            .padding(.top, 10)
                    }
                    Button("Close") {
                        showingList = false
                    }
                    .padding(.vertical, 10)
                    .padding(.horizontal, 20)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .padding(.top, 20)
                }
            })
        }
    }
}

//struct PopupListView: View {
//    let triangleNumbers: [Int]
//    let highlightedNumbers: [Int]
//    @Binding var showingList: Bool
//
//    var body: some View {
//        VStack {
//            List(triangleNumbers, id: \.self) { number in
//                let isHighlighted = highlightedNumbers.contains(number)
//                Text("\(number)")
//                    .background(isHighlighted ? .red : .accentColor)
//            }
//            Button("Close") {
//                showingList = false
//            }
//            .padding(.vertical, 10)
//            .padding(.horizontal, 20)
//            .background(Color.blue)
//            .foregroundColor(.white)
//            .cornerRadius(10)
//            .padding(.top, 20)
//        }
//
//    }
//}

struct TriSqrNumbers_Previews: PreviewProvider {
    static var previews: some View {
        TriSqrNumbers()
    }
}
