//
//  ContentView.swift
//  Date Equation
//
//  Created by Gabriel Lam on 08/02/2023.
//

import SwiftUI

struct ContentView: View {
    @State private var enteredExpression1: String = ""
    @State private var enteredExpression2: String = ""
    @State private var usedNumbersYear: [String] = []
    @State private var usedNumbersMonth: [String] = []
    @State private var usedNumbersDay1: [String] = []
    @State private var usedNumbersDay2: [String] = []
    @State private var result = ""
    @State private var expressionBool = false
    @State private var monthUsed = ""
    @State private var dayUsed = ""
    @State private var yearUsed = ""
    @State private var MUB = false
    @State private var DUB = false
    @State private var YUB = false
    @State private var fullUsed = ""
    let calendar1 = Calendar.current
    let dateFormatter1 = DateFormatter()
    let date1 = Date()
    @State private var but1D = false
    @State private var but2D = false
    @State private var but1M = false
    @State private var but1Y = false
    @State private var but2Y = false
    @State private var move = false
    @State private var combinedExpression = ""
    @State private var num1 = 0
    @State private var num2 = 0
    @State private var oneDigitDay = false
    @State private var firstValueR: Double = 0.0
    @State private var secondValueR: Double = 0.0
    
    let date = Date()
    let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d.M.yy"
        return formatter
    }()
    
    func evaluateExpression(_ expression: String) -> Double? {
        let expression = NSExpression(format: expression)
        return expression.expressionValue(with: nil, context: nil) as? Double
    }
    
    var body: some View {
        VStack(alignment: .center) {
            Text(dateFormatter.string(from: date))
                .font(.largeTitle)
                .padding()
                .fontWeight(.bold)
            Text(result)
                .font(.title)
                .foregroundColor(.black)
            Text(dayUsed)
                .foregroundColor(.black)
            Text(monthUsed)
                .foregroundColor(.black)
            Text(yearUsed)
                .foregroundColor(.black)
            Text(fullUsed)
                .foregroundColor(.green)
                .font(.title)
                .fontWeight(.bold)
            HStack {
                Button(action: {
                    self.enteredExpression1 += "+"
                }) {
                    Text("+")
                        .font(.title)
                }
                .padding()
                Button(action: {
                    self.enteredExpression1 += "-"
                }) {
                    Text("-")
                        .font(.title)
                }
                .padding()
                Button(action: {
                    self.enteredExpression1 += "*"
                }) {
                    Text("*")
                        .font(.title)
                }
                .padding()
                Button(action: {
                    self.enteredExpression1 += "/"
                }) {
                    Text("/")
                        .font(.title)
                }
                .padding()
                Button(action: {
                    self.enteredExpression1 += "("
                }) {
                    Text("(")
                        .font(.title)
                }
                .padding()
                Button(action: {
                    self.enteredExpression1 += ")"
                }) {
                    Text(")")
                        .font(.title)
                }
                .padding()
                Button(action: {
                    if !enteredExpression1.isEmpty {
                        if enteredExpression1.last == "+" || enteredExpression1.last == "-" || enteredExpression1.last == "*" || enteredExpression1.last == "/" || enteredExpression1.last == "(" || enteredExpression1.last == ")" {
                            enteredExpression1.removeLast()
                        } else {
                            enteredExpression1.removeLast()
                            num1 = num1 - 1
                        }
                    }
                }) {
                    Image(systemName: "delete.left")
                        .font(.title)
                }
                .buttonStyle(.bordered)
                .tint(.accentColor)
                .padding()
            }
            
            HStack {
                
                let day = self.calendar1.component(.day, from: self.date)
                
                if self.oneDigitDay == false {
                    let firstDigit = String(day).prefix(1)
                    let buttonText = String(firstDigit)
                    if buttonText.hasPrefix(firstDigit) {
                        Button(action: {
                            if !self.usedNumbersDay1.contains(String(firstDigit)) {
                                self.enteredExpression1 += buttonText
                                self.but1D = true
                                num1 = 1
                            }
                        }) {
                            Text(buttonText)
                                .font(.title)
                        }
                        .disabled(num1 == 1 || num1 >= 1 || move == true)
                        .id(String(firstDigit))
                    } else {
                        Text(buttonText)
                            .font(.title)
                            .foregroundColor(.red)
                    }
                }
                
                
//                    self.num1 = 1
                
                
                
                let secondDigit = String(day).suffix(1)
                let buttonText2 = String(secondDigit)
                if buttonText2.hasPrefix(secondDigit) {
                    Button(action: {
                        if !self.usedNumbersDay2.contains(String(secondDigit)) {
                            self.enteredExpression1 += secondDigit
                            self.but2D = true
                            num1 = 2
                        }
                    }) {
                        Text(buttonText2)
                            .font(.title)
                    }
                    .disabled(num1 < 1 || num1 > 1 || move == true)
                    .id(String(secondDigit))
                } else {
                    Text(buttonText2)
                        .font(.title)
                        .foregroundColor(.red)
                }
                
                
                let month = self.calendar1.component(.month, from: self.date)
                let firstDigitMonth = String(month).prefix(1)
                let buttontextMonth = String(firstDigitMonth)
                
                Button(action: {
                    if !self.usedNumbersMonth.contains(String(firstDigitMonth)) {
                        self.enteredExpression1 += buttontextMonth
                        self.but1M = true
                        num1 = 3
                    }
                }) {
                    Text(buttontextMonth)
                        .font(.title)
                }
                .disabled(num1 < 2 || num1 > 2 || move == true)
                .id(String(firstDigitMonth))
                
                let year = self.calendar1.component(.year, from: self.date)
                let firstDigitYear = String(year).prefix(1)
                let buttontextYear = String(firstDigitYear)
                
                Button(action: {
                    if !self.usedNumbersYear.contains(String(firstDigitYear)) {
                        self.enteredExpression1 += buttontextYear
                        self.but1Y = true
                        num1 = 4
                    }
                }) {
                    Text(buttontextYear)
                        .font(.title)
                }
                .disabled(num1 < 3 || num1 > 3 || move == true)
                .id(String(firstDigitYear))
                
                
                let secondDigitYear = String(year).suffix(1)
                let buttontextYear2 = String(secondDigitYear)
                
                Button(action: {
                    if !self.usedNumbersYear.contains(String(secondDigitYear)) {
                        self.enteredExpression1 += buttontextYear2
                        self.but2Y = true
                        num1 = 5
                    }
                }) {
                    Text(buttontextYear2)
                        .font(.title)
                }
                .disabled(num1 < 4 || num1 > 4 || move == true)
                .id(String(secondDigitYear))
                
            }
            
            TextField("Enter expression", text: $enteredExpression1)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
                .font(.title)
            // enteredExpression 2 Buttons --------------------------------
            
            VStack(alignment: .center) {
                HStack {
                    Button(action: {
                        self.enteredExpression2 += "+"
                    }) {
                        Text("+")
                            .font(.title)
                    }
                    .padding()
                    Button(action: {
                        self.enteredExpression2 += "-"
                    }) {
                        Text("-")
                            .font(.title)
                    }
                    .padding()
                    Button(action: {
                        self.enteredExpression2 += "*"
                    }) {
                        Text("*")
                            .font(.title)
                    }
                    .padding()
                    Button(action: {
                        self.enteredExpression2 += "/"
                    }) {
                        Text("/")
                            .font(.title)
                    }
                    .padding()
                    Button(action: {
                        self.enteredExpression2 += "("
                    }) {
                        Text("(")
                            .font(.title)
                    }
                    .padding()
                    Button(action: {
                        self.enteredExpression2 += ")"
                    }) {
                        Text(")")
                            .font(.title)
                    }
                    .padding()
                    Button(action: {
                        if !enteredExpression2.isEmpty {
                            if enteredExpression2.last == "+" || enteredExpression2.last == "-" || enteredExpression2.last == "*" || enteredExpression2.last == "/" || enteredExpression2.last == "(" || enteredExpression2.last == ")" {
                                enteredExpression2.removeLast()
                            } else {
                                enteredExpression2.removeLast()
                                num1 = num1 - 1
                            }
                        }
                    }) {
                        Image(systemName: "delete.left")
                            .font(.title)
                    }
                    .buttonStyle(.bordered)
                    .tint(.accentColor)
                    .padding()
                }
                
                HStack {
                    
                    let day = self.calendar1.component(.day, from: self.date)
                    
                    if self.oneDigitDay == false {
                        let firstDigit = String(day).prefix(1)
                        let buttonText = String(firstDigit)
                        if buttonText.hasPrefix(firstDigit) {
                            Button(action: {
                                if !self.usedNumbersDay1.contains(String(firstDigit)) {
                                    self.enteredExpression2 += buttonText
    //                                self.usedNumbersDay1.append(String(firstDigit))
                                    self.but1D = true
                                    num1 = 1
                                }
                            }) {
                                Text(buttonText)
                                    .font(.title)
                            }
                            .disabled(num1 == 1 || num1 >= 1 || move == false)
                            .id(String(firstDigit))
                        } else {
                            Text(buttonText)
                                .font(.title)
                                .foregroundColor(.gray)
                        }
                    }
                    
                    let secondDigit = String(day).suffix(1)
                    let buttonText2 = String(secondDigit)
                    if buttonText2.hasPrefix(secondDigit) {
                        Button(action: {
                            if !self.usedNumbersDay2.contains(String(secondDigit)) {
                                self.enteredExpression2 += buttonText2
//                                self.usedNumbersDay2.append(String(secondDigit))
                                self.but2D = true
                                num1 = 2
                            }
                        }) {
                            Text(buttonText2)
                                .font(.title)
                        }
                        .disabled(num1 < 1 || num1 > 1 || move == false)
                        .id(String(secondDigit))
                    } else {
                        Text(buttonText2)
                            .font(.title)
                            .foregroundColor(.gray)
                    }
                    
                    let month = self.calendar1.component(.month, from: self.date)
                    let firstDigitMonth = String(month).prefix(1)
                    let buttontextMonth = String(firstDigitMonth)
                    
                    Button(action: {
                        if !self.usedNumbersMonth.contains(String(firstDigitMonth)) {
                            self.enteredExpression2 += buttontextMonth
//                            self.usedNumbersMonth.append(String(firstDigitMonth))
                            self.but1M = true
                            num1 = 3
                        }
                    }) {
                        Text(buttontextMonth)
                            .font(.title)
                    }
                    .disabled(num1 < 2 || num1 > 2 || move == false)
                    .id(String(firstDigitMonth))
                    
                    let year = self.calendar1.component(.year, from: self.date)
                    let firstDigitYear = String(year).prefix(1)
                    let buttontextYear = String(firstDigitYear)
                    
                    Button(action: {
                        if !self.usedNumbersYear.contains(String(firstDigitYear)) {
                            self.enteredExpression2 += buttontextYear
//                            self.usedNumbersYear.append(String(firstDigitYear))
                            self.but1Y = true
                            num1 = 4
                        }
                    }) {
                        Text(buttontextYear)
                            .font(.title)
                    }
                    .disabled(num1 < 3 || num1 > 3 || move == false)
                    .id(String(firstDigitYear))
                    
                    
                    let secondDigitYear = String(year).suffix(1)
                    let buttontextYear2 = String(secondDigitYear)
                    
                    Button(action: {
                        if !self.usedNumbersYear.contains(String(secondDigitYear)) {
                            self.enteredExpression2 += buttontextYear2
//                            self.usedNumbersYear.append(String(secondDigitYear))
                            self.but2Y = true
                            num1 = 5
                        }
                    }) {
                        Text(buttontextYear2)
                            .font(.title)
                    }
                    .disabled(num1 < 4 || num1 > 4 || move == false)
                    .id(String(secondDigitYear))
                    
                }
                
                
                TextField("Enter expression", text: $enteredExpression2)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                    .font(.title)
                
                HStack {
                    Button(action: {
                        self.move = true
                    }) {
                        Text("=")
                            .font(.title)
                            .fontWeight(.bold)
                    }
                    .buttonStyle(.bordered)
                    .tint(.accentColor)
                    
                    Button(action: {
                        self.enteredExpression1 = ""
                        self.enteredExpression2 = ""
                        self.usedNumbersYear = []
                        self.usedNumbersMonth = []
                        self.usedNumbersDay2 = []
                        self.usedNumbersDay1 = []
                        self.result = ""
                        self.monthUsed = ""
                        self.dayUsed = ""
                        self.yearUsed = ""
                        self.MUB = false
                        self.DUB = false
                        self.YUB = false
                        self.but1D = false
                        self.but2D = false
                        self.but1M = false
                        self.but1Y = false
                        self.but2Y = false
                        self.move = false
                        self.fullUsed = ""
                        self.num1 = 0
                        self.num2 = 0
                        self.oneDigitDay = false // REMOVE FOR PRODUCTION BUILD
                    }) {
                        Text("Clear")
                    }
                    .buttonStyle(.bordered)
                    .tint(.accentColor)
                    .font(.title)
                    
                    Button(action: {
                        // Call function to evaluate enteredExpression box
                        if evaluateExpression(enteredExpression1)! == evaluateExpression(enteredExpression2)! {
                            self.result = "Expressions are equal"
                            self.expressionBool = true
                        } else {
                            self.result = "Expressions are not equal"
                        }
                        
                        
                        if expressionBool == true {
                            if but1M == true {
                                self.monthUsed = "Month - True"
                                self.MUB = true
                            } else {
                                self.monthUsed = "Month - False"
                            }
                            if but1D == true && but2D == true {
                                self.dayUsed = "Day - True"
                                self.DUB = true
                            } else {
                                self.dayUsed = "Day - False"
                            }
                            if but1Y == true && but2Y == true {
                                self.yearUsed = "Year - True"
                                self.YUB = true
                            } else {
                                self.yearUsed = "Year - False"
                            }
                            if YUB == true && DUB == true && MUB == true {
                                self.fullUsed = "Congrates - You have used all the numbers in the date!"
                            }
                        }
                        
                    }) {
                        Text("Evaluate")
                    }
                    .buttonStyle(.bordered)
                    .tint(.accentColor)
                    .font(.title)
                }
                // Code to determine if the day only contains one digit
                VStack {
                    Button(action: {
                        let today = Date()
                        if let day = calendar1.dateComponents([.day], from: today).day,
                           [1, 2, 3, 4, 5, 6, 7, 8, 9].contains(day) {
                            self.oneDigitDay = true
                            num1 = 1
                            self.but1D = true
                        }
                        }) {
                            Text("Start")
                        }
                        .buttonStyle(.bordered)
                        .tint(.accentColor)
                        .font(.title)
                }
                
                if #available(iOS 16.0, *) {
                    Text("Note: Clicking the Eavaluate button will crash the app if the two expression boxes are empty.")
                        .padding()
                        .fontWeight(.bold)
                } else {
                    // Fallback on earlier versions
                    Text("Note: Clicking the Evaluate button will crash the app if the two expressions boxes are empty.")
                }
                
                var combinedExpression: String {
                    "\(enteredExpression1) = \(enteredExpression2)"
                }
                
            }
        }
        .background(Color(uiColor: .lightGray))
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
