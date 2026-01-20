//
//  ContentView.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var authManager = SupabaseManager.shared
    
    var body: some View {
        Group {
            if authManager.session != nil {
                MainTabView()
            } else {
                LoginScreen()
            }
        }
        .animation(.default, value: authManager.session)
    }
}

#Preview {
    ContentView()
}
