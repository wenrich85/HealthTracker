//
//  MotivationalQuoteService.swift
//  HealthTracker
//
//  Created by Wendell Richards on 2/17/26.
//

import Foundation

class MotivationalQuoteService {
    
    // MARK: - Singleton
    static let shared = MotivationalQuoteService()
    private init() {}
    
    // MARK: - API Configuration
    private let apiURL = "https://zenquotes.io/api/random"
    
    // MARK: - Fallback Quotes
    private let fallbackQuotes: [MotivationalQuote] = [
        MotivationalQuote(quote: "Every step counts towards your goal!", author: "Health Wisdom"),
        MotivationalQuote(quote: "Hydration is the foundation of health.", author: "Wellness Guide"),
        MotivationalQuote(quote: "Small progress is still progress.", author: "Daily Motivation"),
        MotivationalQuote(quote: "Your body deserves the best fuel.", author: "Nutrition Tip"),
        MotivationalQuote(quote: "Consistency beats perfection.", author: "Fitness Coach"),
        MotivationalQuote(quote: "Listen to your body, it knows.", author: "Health Wisdom"),
        MotivationalQuote(quote: "One glass at a time builds oceans.", author: "Hydration Tip"),
        MotivationalQuote(quote: "Energy comes from what you consume.", author: "Nutrition Guide")
    ]
    
    // MARK: - Fetch Quote
    
    func fetchQuote() async -> MotivationalQuote {
        guard let url = URL(string: apiURL) else {
            return getRandomFallbackQuote()
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let responses = try JSONDecoder().decode([MotivationalQuote.APIResponse].self, from: data)
            
            if let response = responses.first {
                return MotivationalQuote(quote: response.q, author: response.a)
            }
        } catch {
            print("API Error: \(error.localizedDescription)")
        }
        
        return getRandomFallbackQuote()
    }
    
    func getRandomFallbackQuote() -> MotivationalQuote {
        fallbackQuotes.randomElement() ?? fallbackQuotes[0]
    }
}


