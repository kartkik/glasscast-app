//
//  SupabaseManager.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI
import Combine
import Supabase

/// Manages Supabase authentication and client instance.
@MainActor
class SupabaseManager: ObservableObject {
    static let shared = SupabaseManager()
    
    let client: SupabaseClient
    
    @Published var session: Session?
    @Published var user: User?
    @Published var isLoading = false
    @Published var authError: String?
    
    private init() {
        self.client = SupabaseClient(
            supabaseURL: SupabaseConfig.url,
            supabaseKey: SupabaseConfig.anonKey
        )
        
        // Listen for auth state changes
        Task {
            for await (event, session) in client.auth.authStateChanges {
                self.session = session
                self.user = session?.user
                print("Auth event: \(event)")
            }
        }
    }
    
    // MARK: - Auth Actions
    
    func signUp(email: String, password: String) async {
        isLoading = true
        authError = nil
        do {
            try await client.auth.signUp(email: email, password: password)
        } catch {
            authError = error.localizedDescription
        }
        isLoading = false
    }
    
    func signIn(email: String, password: String) async {
        isLoading = true
        authError = nil
        do {
            try await client.auth.signIn(email: email, password: password)
        } catch {
            authError = error.localizedDescription
        }
        isLoading = false
    }
    
    func signOut() async {
        isLoading = true
        do {
            try await client.auth.signOut()
            self.session = nil
            self.user = nil
        } catch {
            authError = error.localizedDescription
        }
        isLoading = false
    }
    
    // MARK: - Favorite Cities CRUD
    
    func fetchFavoriteCities() async throws -> [FavoriteCity] {
        guard let userId = user?.id else {
            throw NSError(domain: "SupabaseManager", code: 401, userInfo: [NSLocalizedDescriptionKey: "User not authenticated"])
        }
        
        return try await client
            .from("favorite_cities")
            .select()
            .eq("user_id", value: userId.uuidString)
            .order("created_at", ascending: false)
            .execute()
            .value
    }
    
    func addFavoriteCity(name: String, lat: Double, lon: Double) async throws {
        guard let userId = user?.id else {
            throw NSError(domain: "SupabaseManager", code: 401, userInfo: [NSLocalizedDescriptionKey: "User not authenticated"])
        }
        
        let newFavorite = FavoriteCity(
            id: UUID(),
            user_id: userId,
            city_name: name,
            lat: lat,
            lon: lon,
            created_at: Date()
        )
        
        try await client
            .from("favorite_cities")
            .insert(newFavorite)
            .execute()
    }
    
    func removeFavoriteCity(id: UUID) async throws {
        try await client
            .from("favorite_cities")
            .delete()
            .eq("id", value: id.uuidString)
            .execute()
    }
}

