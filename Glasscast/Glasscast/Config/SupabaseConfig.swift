//
//  SupabaseKeys.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import Foundation

/// Supabase configuration keys.
/// IMPORTANT: Replace these with your actual Supabase project URL and Anon Key.
struct SupabaseConfig {
    static let url: URL = {
        let rawURL: String = try! AppConfig.value(for: "SUPABASE_URL")
        let trimmedURL = rawURL.trimmingCharacters(in: .whitespacesAndNewlines)
                              .trimmingCharacters(in: CharacterSet(charactersIn: "\""))
        
        let finalURLString: String
        if trimmedURL.lowercased().hasPrefix("http") {
            finalURLString = trimmedURL
        } else {
            finalURLString = "https://\(trimmedURL)"
        }
        
        guard let url = URL(string: finalURLString), url.host != nil else {
            fatalError("❌ Invalid SUPABASE_URL: '\(finalURLString)'. Please check your .xcconfig and Info.plist mapping.")
        }
        
        print("✅ Supabase initialized with host: \(url.host!)")
        return url
    }()
    static let anonKey: String = {
        try! AppConfig.value(for: "SUPABASE_ANON_KEY")
    }()
}
