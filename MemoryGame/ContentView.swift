//
//  ContentView.swift
//  MemoryGame
//
//  Created by Kamil Wójcicki on 01/03/2026.
//

import SwiftUI

struct ContentView: View {
    let title: String = "Memo"
    
    @ObservedObject var viewModel: MemoGameViewModel
    
    var body: some View {
        VStack(spacing: 10) {
            Text(title)
                .font(.largeTitle)
            Group {
                mainCardDisplay
                
                cardDisplay
                
                Spacer()
                
                shuffleButton

                buildThemeButtons
            }
            .foregroundStyle(viewModel.themeColor)
        }
        .padding()
        
    }
}

extension ContentView {
    private var shuffleButton: some View {
        Button {
            withAnimation(.spring) {
                viewModel.shuffle()
            }
        } label: {
            Text("SHUFFLE")
        }
    }
    
    private var mainCardDisplay: some View {
        Group {
            if let mainCard = viewModel.mainCard {
                CardView(card: mainCard)
                    .aspectRatio(0.65, contentMode: .fit)
                    .frame(maxHeight: 300)
            } else {
                Text("??")
                    .font(.headline)
            }
        }
        .padding(.bottom)
    }
    
    private var buildThemeButtons: some View {
        HStack {
            let themes = Theme.allCases
            
            ForEach(themes.indices, id: \.self) { index in
                ThemeButton(theme: themes[index]) {
                    let selectedTheme = themes[index]
                    viewModel.changeTheme(to: selectedTheme)
                }

                if index < themes.count - 1 {
                    Spacer()
                }
            }
        }
    }
    
    private var cardDisplay: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 85), spacing: 0)], spacing: 0) {
            ForEach(viewModel.cards) { card in
                CardView(card: card)
                    .padding(4)
                    .aspectRatio(2/3, contentMode: .fit)
                    .onTapGesture {
                        viewModel.choose(card)
                    }
            }
        }
    }
}

#Preview {
    ContentView(viewModel: MemoGameViewModel())
}
