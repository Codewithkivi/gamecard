//
//  ContentView.swift
//  gamecard
//
//  Created by Mac04 on 16/02/26.
//

import SwiftUI
struct cardmodel: Identifiable {
    let id = UUID()
    let name: String
    var ismatched: Bool=false
    var isfaceup: Bool=false
}
struct ContentView: View {
    @State private var cards: [cardmodel] = []
    @State private var Selection1: Int? = nil
    let cardNames = ["t1","t2"]
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
        ]
    init() {
        _cards = State (initialValue: newcard())
    }
    
    
    var body: some View {
        
        NavigationStack{
            VStack{
                Text(" Match The Deck Game")
                    .bold()
                    .font(.largeTitle)
                    .padding()
                LazyVGrid(columns:columns,spacing: 10){
                    ForEach(cards.indices,id: \.self) { index in
                        ZStack{
                            
            if cards[index].isfaceup || cards[index].ismatched{
                                Image("\(cards[index].name)")
                                    .resizable()
                                    .scaledToFit()
                                    .padding(10)
                                    .background(Color.white)
                Image(systemName: "checkmark.circle")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .foregroundColor(Color.white)
                    .padding(.leading,130)
                    .padding(.top,65)
                                
                            }else{
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.red)
                                
                            }
                            
                        }
                        .frame(height:200)
                        .onTapGesture {
                        hendlecardTap(index: index)
                        }
                    }
                    
                }
            }
            Button ( "Restart" ){
               
            }
            .border(Color.black)
            .padding()
            .background (Color.black)
            .cornerRadius(20)
        }
        
    }
    func newcard() -> [cardmodel]{
        var newcard: [cardmodel] = []
        
        for name in cardNames{
            newcard.append(cardmodel(name: name))
            newcard.append(cardmodel(name: name))
        }
        return newcard.shuffled()
    }
    
    func hendlecardTap(index: Int){
        if cards[index].ismatched || cards[index].isfaceup {
            return
        }
        cards[index].isfaceup = true
        if let firstIndex = Selection1 {
            if cards [firstIndex].name == cards [index].name{
                cards[firstIndex].ismatched = true
                cards[index].ismatched = true
            }else {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1){
                    cards[firstIndex].isfaceup = false
                    cards[index].isfaceup = false
                }
            }
            Selection1 = nil
        }else {
                Selection1 = index
            }
        }
        
    }

#Preview {
    ContentView()
}
