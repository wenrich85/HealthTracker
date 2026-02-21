//
//  UserGoals.swift
//  HealthTracker
//
//  Created by Wendell Richards on 2/12/26.
//

import Foundation
import Combine

struct UserGoals: Codable {
    var dailyCalories: Double
    var dailyWaterGoal: Double
    
    static let defaultGoal = UserGoals(
        dailyCalories: 2000,
        dailyWaterGoal: 3000
    )
}
