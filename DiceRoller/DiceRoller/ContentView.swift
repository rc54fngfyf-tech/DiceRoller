//  ContentView.swift
//  DiceRoller
//  Created on 7/12/26.
import SwiftUI

struct ContentView: View {
    @State private var numbers = Int.random(in: 1..<7)
    
    var body: some View {
        VStack {
            ZStack {
                LinearGradient(colors: [.blue, .gray], startPoint: .bottom, endPoint: .top)
                    .ignoresSafeArea()
                
                VStack {
                    Text("Dice Roller")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)
                        .padding()
                    
                    Image(systemName: "die.face.\(numbers).fill")
                        .font(.system(size: 75, weight: .semibold, design: .rounded))
                        .foregroundStyle(.black)
                    
                    Text("\(numbers)")
                        .font(.title)
                        .foregroundStyle(.primary)
                    
                    VStack {
                        Button("Roll") {
                            numbers = Int.random(in: 1..<7)
                        }
                        .buttonStyle(.glassProminent)
                        .foregroundStyle(.secondary)
                        .font(.system(size: 25, weight: .semibold, design: .rounded))
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
