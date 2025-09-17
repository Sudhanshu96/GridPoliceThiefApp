//
//  ContentView.swift
//  GridPoliceThiefApp
//
//  Created by Sudhanshu Vohra on 17/09/25.
//

import SwiftUI

//dhruv@indmoney.com
//-- Github repo of the code
//-- video screencast where i render multiple sizes of the grid, and i also utilize the reset button 4-5 times.

struct ContentView: View {
    
    // MARK: - State Properties
    @State private var rowsText: String = ""
    @State private var columnsText: String = ""
    
    @State private var generateGrid: Bool = false
    
    @FocusState private var focusedField: Field?
    
    enum Field {
        case rows, columns
    }
    
    // MARK: - Main View
    var body: some View {
        NavigationView {
            VStack {
                InputPage()
                
                NavigationLink(
                    destination: grid,
                    isActive: $generateGrid
                ) {
                    EmptyView()
                }
                
            }
            .padding()
        }
    }
    
    @ViewBuilder
    private var grid: some View {
        if generateGrid,
           let rows = Int(rowsText),
           let columns = Int(columnsText),
           rows > 0, columns > 0, rows <= 20, columns <= 20 {
            GridView(rows: rows, columns: columns)
        } else {
            EmptyView()
        }
    }
    
    // MARK: - Input Page
    @ViewBuilder
    private func InputPage() -> some View {
        VStack(spacing: 16) {
            
            TextField("Enter the Number of rows:", text: $rowsText)
                .textFieldStyle(.roundedBorder)
                .focused($focusedField, equals: .columns)
                .onSubmit {
                    focusedField = .columns
                }
            
            
            TextField("Enter the Number of columns:", text: $columnsText)
                .textFieldStyle(.roundedBorder)
                .focused($focusedField, equals: .rows)
                .onSubmit {
                    focusedField = nil
                }
            
            Button {
                generateGrid = true
            } label: {
                Text("Generate")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            
        }
    

    }
    
}



#Preview {
    ContentView()
}
