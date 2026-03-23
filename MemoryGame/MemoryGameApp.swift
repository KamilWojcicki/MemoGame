//
//  MemoryGameApp.swift
//  MemoryGame
//
//  Created by Kamil Wójcicki on 01/03/2026.
//

import SwiftUI

@main
struct MemoryGameApp: App {
    
    @StateObject private var viewModel = MemoGameViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: viewModel)
        }
    }
}
