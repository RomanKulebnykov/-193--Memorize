//
//  ContentView.swift
//  Memorize
//
//  Created by Roman Kulebnykov on 08.11.2025.
//

import SwiftUI

struct ContentView: View {
    let emojis = ["👻","🎃","😈","☠️","🤡","🧟‍♀️","🧛‍♂️","🧜‍♀️","🧝🏻‍♀️","🧌","🦹"]
    
    var body: some View {

            ScrollView {
                cards
                    .foregroundStyle(.orange)
                    .padding()
            }
   
    }
    
    var cards: some View {
        LazyVGrid(columns: [GridItem(),GridItem(),GridItem()]) {
            ForEach(emojis.indices,id: \.self) { i in
                CardView(content: emojis[i])
                    .aspectRatio(2/3, contentMode: .fit)
            }
        }
    }
}

struct CardView: View {
    let content: String
    @State var isFaceUp: Bool = true
    
    var body: some View {
        let base = RoundedRectangle(cornerRadius: 12)
        ZStack {
            
            if isFaceUp {
                base.foregroundStyle(.white)
                base.strokeBorder(style: .init(lineWidth: 2))
                Text(content).font(.largeTitle).opacity(1.0)
            }else{
                base
                Text(content).font(.largeTitle).opacity(0.0)
            }
        }
        .onTapGesture {
            isFaceUp.toggle()
            print("Tapped")
        }
    }
}

#Preview {
    ContentView()
}
