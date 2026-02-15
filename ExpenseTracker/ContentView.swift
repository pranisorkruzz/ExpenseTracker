//
//  ContentView.swift
//  ExpenseTracker
//
//  Created by Pranish Poudel on 14/02/2026.
//

import SwiftUI

struct Expense : Identifiable {
    let id  = UUID()
    let amount : Double
    let category : String
}

struct ContentView: View {
    
    @State private var expenses : [Expense] = []
    @State private var showAmountField : Bool = false
    @State private var newAmount = ""
    let categories = ["food" , "gym" , "entertainment" , "groceries"]
    @State private var selectedCategory = "food"
    @State private var filteredCategory = "all"
    
    var filteredExpenses : [Expense] {
        if filteredCategory == "all"{
            return expenses
        } else{
            return expenses.filter{
                $0.category == filteredCategory
            }
        }
    }
    
    var body: some View {
        NavigationStack{
            ZStack{
                
                Color.blue.ignoresSafeArea()
                
                VStack{
                    
                    Picker("FilterCategory" , selection: $filteredCategory){
                        Text("All").tag("all")
                        ForEach(categories , id:\.self){
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    
                    List{
                        ForEach(filteredExpenses){
                            expense in
                            HStack{
                                Text(expense.category)
                                Spacer()
                                Text("$\(expense.amount , specifier: "%.2f")")
                                    .bold()
                            }
                            
                            
                        }
                        .onDelete{
                            indexSet in expenses.remove(atOffsets: indexSet)
                        }
                        .listRowBackground(Color.white)
                        .font(.title3.bold())
                        
                        
                    }
                    .listStyle(.plain)
                    .padding(.horizontal , 20)
                    
                    
                    Spacer()
                    
                    
                        if showAmountField{
                            VStack{
                                TextField("Enter Amount" , text: $newAmount)
                                    .font(.title2)
                                    .foregroundStyle(Color.black)
                                    .keyboardType(.decimalPad)
                                
                                Picker("Category" , selection: $selectedCategory){
                                    ForEach(categories , id: \.self){
                                        Text($0)
                                    }
                                }
                                .pickerStyle(.segmented)
                                
                                Button("Add"){
                                    if let amount = Double(newAmount) ,!newAmount.isEmpty{
                                        let newExpense = Expense(amount: amount,
                                                                 category: selectedCategory)
                                        expenses.append(newExpense)
                                        newAmount = ""
                                        selectedCategory = "food"
                                        showAmountField = false
                                    }
                                }
                                .foregroundStyle(Color.black)
                                .padding()
                                .background(Color.white)
                                .clipShape(Capsule())
                            }
                            
                        }
                        
                        
                            
                    
                   
                    HStack{
                        
                    
                        Button{
                            showAmountField.toggle()
                        }label: {
                            Image(systemName: "plus")
                        }
                        .foregroundStyle(Color.black)
                        .font(.largeTitle)
                        .padding()
                        .background(Color.white)
                        .clipShape(Capsule())
                        
                    }
                }
            }
            .navigationTitle("Expense Tracker")
        }
        
    }
}

#Preview {
    ContentView()
}
