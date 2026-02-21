//
//  HealthViewModel.swift
//  HealthTracker
//
//  Created by Wendell Richards on 2/12/26.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class HealthViewModel: ObservableObject {
    @Published var goals: UserGoals
    
    @Published var todayCalories: Double = 0
    
    @Published var todayWater: Double = 0
    
    @Published var currentQuote: MotivationalQuote?
    
    @Published var isLoadingQuote: Bool = false
    
    @Published var showQuoteOverlay: Bool = false
    
    // MARK: - Services
    private let storage = StorageManager.shared
    private let quoteService = MotivationalQuoteService.shared
    private let haptics = HapticManager.shared
    
    // MARK: - Computed Properties
    
    var caloriesProgress: Double {
        min(todayCalories / goals.dailyCalories, 1.0)
    }
    
    var waterProgress: Double {
        min(todayWater / goals.dailyWaterGoal, 1.0)
    }
    
    var caloriesGoalMet: Bool {
        todayCalories >= goals.dailyCalories
    }
    
    var waterGoalMet: Bool {
        todayWater >= goals.dailyWaterGoal
    }
    
    // MARK: - Initialization
    
    init() {
        self.goals = StorageManager.shared.loadGoals()
        refreshTodayData()
    }
    
    // MARK: - Public Methods
    
    func refreshTodayData() {
        todayCalories = storage.getTodayTotal(for: .calories)
        todayWater = storage.getTodayTotal(for: .water)
    }
    
    /// - Parameter amount: Calories to add
    func addCalories(_ amount: Double) {
        let entry = DiaryEntry(type: .calories, value: amount)
        storage.addEntry(entry)
        
        // Update UI
        todayCalories += amount
        
        // Haptic feedback
        haptics.playDirectionUp()
        
        // Check for goal achievement
        if caloriesGoalMet {
            haptics.playNotification()
        }
        
        // Fetch motivational quote
        fetchQuoteAfterEntry()
    }
    
    /// - Parameter amount: Water in ml to add
    func addWater(_ amount: Double) {
        let entry = DiaryEntry(type: .water, value: amount)
        storage.addEntry(entry)
        
        // Update UI
        todayWater += amount
        
        // Haptic feedback
        haptics.playDirectionUp()
        
        // Check for goal achievement
        if waterGoalMet {
            haptics.playNotification()
        }
        
        // Fetch motivational quote
        fetchQuoteAfterEntry()
    }
    
    func updateGoals(calories: Double, water: Double) {
        goals = UserGoals(dailyCalories: calories, dailyWaterGoal: water)
        storage.saveGoals(goals)
        haptics.playSuccess()
    }
    
    func fetchQuoteAfterEntry() {
        isLoadingQuote = true
        showQuoteOverlay = true
        
        Task {
            currentQuote = await quoteService.fetchQuote()
            isLoadingQuote = false
            
            // Auto-dismiss after 3 seconds
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            showQuoteOverlay = false
        }
    }
    
    func playClickHaptic() {
        haptics.playClick()
    }
}
