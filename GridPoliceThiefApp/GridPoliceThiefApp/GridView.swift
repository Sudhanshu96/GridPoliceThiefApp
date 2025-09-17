//
//  GridView.swift
//  GridPoliceThiefApp
//
//  Created by Sudhanshu Vohra on 17/09/25.
//

import SwiftUI

// MARK: - Models
struct GridPosition: Equatable {
    let row: Int
    let column: Int
}

struct GridState {
    let rows: Int
    let columns: Int
    var policePosition: GridPosition
    var thiefPosition: GridPosition
    
    mutating func regeneratePositions() {
        let newPositions = Self.generateRandomPositions(rows: rows, columns: columns)
        self.policePosition = newPositions.police
        self.thiefPosition = newPositions.thief
    }
    
    // MARK: - Utility Method
    static func generateRandomPositions(rows: Int, columns: Int) -> (police: GridPosition, thief: GridPosition) {
        let policeRow = Int.random(in: 0..<rows)
        let policeColumn = Int.random(in: 0..<columns)
        let policePosition = GridPosition(row: policeRow, column: policeColumn)
        
        var thiefRow: Int
        var thiefColumn: Int
        
        // Ensure thief is not on the same row and column as police
        repeat {
            thiefRow = Int.random(in: 0..<rows)
        } while thiefRow == policeRow
        
        repeat {
            thiefColumn = Int.random(in: 0..<columns)
        } while thiefColumn == policeColumn
        
        let thiefPosition = GridPosition(row: thiefRow, column: thiefColumn)
        
        return (police: policePosition, thief: thiefPosition)
    }
}

struct GridView: View {
    
    // MARK: - State Properties
    @State private var changePosition: Bool = false
    
    // MARK: - Int
    var rows: Int
    var columns: Int
    
    // MARK: - Init
    @State private var gridState: GridState
    
    init(rows: Int, columns: Int) {
        self.rows = rows
        self.columns = columns
        let positions = GridState.generateRandomPositions(rows: rows, columns: columns)
        self._gridState = State(initialValue: GridState(
            rows: rows,
            columns: columns,
            policePosition: positions.police,
            thiefPosition: positions.thief
        ))
    }
    
    init?(rows: String, columns: String) {
        if let row = Int(rows),
           let column = Int(columns) {
            self.init(rows: row, columns: column)
        }
        
        return nil
    }
    
    var body: some View {
        
        ScrollView {
            VStack(spacing: 16) {
                Grid(withRows: rows, andColumns: columns)
                
                Button {
                    changePositions()
                } label: {
                    Text("Change Position")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green)
                        .cornerRadius(10)
                }
            }
            
        }
        .padding()
        .navigationTitle("Police & Thief Grid")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Actions
    private func changePositions() {
        withAnimation(.easeInOut(duration: 0.3)) {
            gridState.regeneratePositions()
        }
    }
    
    // MARK: - Grid View
    @ViewBuilder
    private func Grid(withRows rows: Int, andColumns columns: Int) -> some View {
                
        VStack(spacing: 8) {
            
            ForEach(0..<rows) { row in
                HStack(spacing: 8) {
                    ForEach(0..<columns) { column in
                        
                        ZStack {
                            GridItem(atRow: row, andColumn: column)
                            
                        }.background {
                            Rectangle()
                                .foregroundColor(.blue)
                        }
                    }
                }
            }
        }
    }
    
    @ViewBuilder
    private func GridItem(atRow row: Int, andColumn column: Int) -> some View {
        
        if row == gridState.policePosition.row && column == gridState.policePosition.column {
            Text("👮‍♂️")
                .font(.largeTitle)
                .foregroundStyle(Color.white)
        } else if row == gridState.thiefPosition.row && column == gridState.thiefPosition.column {
            Text("👻")
                .font(.largeTitle)
                .foregroundStyle(Color.white)
        } else {
            Text("0")
                .font(.largeTitle)
                .foregroundStyle(Color.white)
        }
    }
}
