//
//  LoginViewModel.swift
//  Glasscast
//
//  Created by LoreMine on 20/01/26.
//

import SwiftUI
import Combine

@MainActor
class LoginViewModel: ObservableObject {
    @Published var authMode: AuthMode = .signIn
    @Published var email = ""
    @Published var password = ""
    @Published var isPasswordVisible = false
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let authManager = SupabaseManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Sync error messages from manager
        authManager.$authError
            .assign(to: \.errorMessage, on: self)
            .store(in: &cancellables)
        
        // Sync loading state
        authManager.$isLoading
            .assign(to: \.isLoading, on: self)
            .store(in: &cancellables)
    }
    
    func authenticate() async {
        guard !email.isEmpty && !password.isEmpty else { return }
        
        if authMode == .signIn {
            await authManager.signIn(email: email, password: password)
        } else {
            await authManager.signUp(email: email, password: password)
        }
    }
}
