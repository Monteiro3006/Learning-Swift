//
//  ContentView.swift
//  Memorize
//
//  Created by Cehpas Monteiro on 29/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var emojis = ["😳", "😲", "🃏", "🃍", "🥳", "🤯"]
    @State private var countEmojis = 1
    
    
    var body: some View {
        VStack {
            cards
        }
    }
    var Add:some View{
        HStack{
            removeCard
            Spacer()
            cardAdder
        }
    }
    
    var cards:some View {
        ScrollView{
            LazyVGrid(columns: [GridItem(.flexible()),GridItem(.flexible())]) {
                ForEach(emojis[0..<countEmojis], id:\.self) { emoji in
                    CardView(content: emoji)
                        .aspectRatio(2/3, contentMode: .fit)
                }
                
            }
        }
        .foregroundStyle(.red)
        .padding(.horizontal)
        .toolbar {ToolbarItem(placement: .bottomBar) {Add}}
    }
    
    func cardCountAjuster(by offset:Int, symbol:String)-> some View{
        Button(action:{countEmojis += offset}){
            Image(systemName: symbol)
        }.disabled(countEmojis + offset < 1 || countEmojis + offset > emojis.count)
    }
    
    var removeCard:some View{
        cardCountAjuster(by: -1, symbol: "minus.circle.fill")
    }
    var cardAdder:some View{
        cardCountAjuster(by: +1, symbol: "plus.circle.fill")
    }
    
}

#Preview {
    ContentView()
}

struct CardView:View {
    let content:String
    @State private var flipped = false
    
    var body: some View {
        ZStack{
            let base = RoundedRectangle(cornerRadius: 10)
            
            Group{
                base.fill(.white)
                base.strokeBorder(lineWidth: 2)
                Text(content)
                    .font(.system(size: 60))
            }
            .opacity(flipped ? 1 : 0)
            base.fill(.orange)
                .opacity(flipped ? 0 : 1)
        
        }
        .onTapGesture {flipped.toggle()}
    }
}
