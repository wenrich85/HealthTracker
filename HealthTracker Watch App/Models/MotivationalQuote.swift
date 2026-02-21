//
//  MotivationalQuote.swift
//  HealthTracker
//
//  Created by Wendell Richards on 2/17/26.
//

import Foundation

struct MotivationalQuote: Codable {
    let quote: String
    let author: String
    
    struct APIResponse: Codable {
        let q: String
        let a: String
    }
}
