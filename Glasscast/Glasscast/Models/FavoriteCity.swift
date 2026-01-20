//
//  FavoriteCity.swift
//  Glasscast
//
//  Created by LoreMine on 20/01/26.
//

import Foundation

struct FavoriteCity: Identifiable, Codable, Equatable {
    let id: UUID?
    let user_id: UUID?
    let city_name: String
    let lat: Double
    let lon: Double
    let created_at: Date?
    
    enum CodingKeys: String, CodingKey {
        case id
        case user_id = "user_id"
        case city_name = "city_name"
        case lat
        case lon
        case created_at = "created_at"
    }
}
