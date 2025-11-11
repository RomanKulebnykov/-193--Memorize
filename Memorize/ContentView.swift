//
//  ContentView.swift
//  Memorize
//
//  Created by Roman Kulebnykov on 08.11.2025.
//

import SwiftUI

struct ContentView: View {
    let emojis = ["👻","🎃","😈","☠️","🤡","🧟‍♀️","🧛‍♂️","🧜‍♀️","🧝🏻‍♀️","🧌","🦹"]
    @State var cardCount = 4
    
    var body: some View {
        VStack {
            ScrollView {
                cards
                    .foregroundStyle(.orange)
                    .padding()
            }
            Spacer()
            cardCounAdjusters
                .padding([.horizontal],32)
        }
    }
    
    func cardCounAdjuster(by offset: Int, symbol:String)-> some View{
        Button {
            cardCount += offset
        } label: {
            Image(systemName: symbol)
        }
        .disabled(cardCount + offset < 1 || cardCount + offset > emojis.count)
    }
    
    var cardRemover: some View{
        cardCounAdjuster(by: -1, symbol: "rectangle.stack.badge.minus")
    }
    
    var cardAdder: some View {
        cardCounAdjuster(by: +1, symbol: "rectangle.stack.fill.badge.plus")
    }
    
    var cardCounAdjusters: some View {
        HStack{
            cardAdder
            Spacer()
            cardRemover
        }
        .imageScale(.large)
        .font(.largeTitle)
    }
    
    var cards: some View {
        LazyVGrid(columns: [GridItem(),GridItem(),GridItem()]) {
            ForEach(0..<cardCount,id: \.self) { i in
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
