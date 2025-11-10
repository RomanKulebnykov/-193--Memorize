//
//  ContentView.swift
//  Memorize
//
//  Created by Roman Kulebnykov on 08.11.2025.
//

import SwiftUI

struct ContentView: View {
    let emojis = ["👻","🎃","😈","☠️","🤡","🧟‍♀️","🧛‍♂️","🧜‍♀️","🧝🏻‍♀️"]
    @State var cardCount = 4
    
    var cardRemover: some View{
        Button {
            if cardCount > 1 {cardCount -= 1}
        } label: {
            Image(systemName: "rectangle.stack.badge.minus")
        }
    }
    
    var cardAdder: some View {
        Button {
            if cardCount < emojis.count{cardCount += 1}
        } label: {
            Image(systemName: "rectangle.stack.fill.badge.plus")
        }
    }
    
    var cards: some View {
        HStack {
            ForEach(0..<cardCount,id: \.self) { i in
                CardView(content: emojis[i])
            }
        }
    }
    
    var body: some View {
        VStack {
            cards
            .foregroundStyle(.orange)
            .padding()
            
            HStack{
                cardAdder
                Spacer()
                cardRemover
            }
            .imageScale(.large)
            .font(.largeTitle)
            .padding([.horizontal],32)
        }
        
    }
}

struct CardView: View {
    let content: String
    @State var isFaceUp: Bool = true
    
    var body: some View {
        
        ZStack {
            let base = RoundedRectangle(cornerRadius: 12)
            if isFaceUp {
                
                base.foregroundStyle(.white)
                base.strokeBorder(style: .init(lineWidth: 2))
                Text(content).font(.largeTitle)
            }else{
                base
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
