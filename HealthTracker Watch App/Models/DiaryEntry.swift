//
//  DiaryEntry.swift
//  HealthTracker
//
//  Created by Wendell Richards on 2/14/26.
//
import Foundation
import Combine



struct DiaryEntry: Identifiable, Codable {
    let id: UUID
    let type: EntryType
    let value: Double
    let timeStamp: Date
    
    
    init(id: UUID = UUID(), type: EntryType, value: Double, timestamp: Date = Date()){
        self.id = id
        self.type = type
        self.value = value
        self.timeStamp = timestamp
    }
}

enum EntryType: String, Codable, CaseIterable {
    case calories = "calories"
    case water = "water"
    
    var icon: String {
        switch self {
        case .calories: return "flame.fill"
        case .water: return "water.fill"
        }
    }
    
    var unit: String {
        switch self {
        case .calories: return "kcal"
        case .water: return "ml"
        }
    }
    
    var color: String {
        switch self {
        case .calories: return "orange"
        case .water: return "cyan"
        }
    }
}
