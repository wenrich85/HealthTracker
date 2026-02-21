//
//  HapticManger.swift
//  HealthTracker
//
//  Created by Wendell Richards on 2/17/26.
//

import WatchKit

class HapticManager {
    
    // MARK: - Singleton
    static let shared = HapticManager()
    private init() {}
    
    // MARK: - Haptic Types
    
    func playSuccess() {
        WKInterfaceDevice.current().play(.success)
    }
    
    func playClick() {
        WKInterfaceDevice.current().play(.click)
    }
    
    func playNotification() {
        WKInterfaceDevice.current().play(.notification)
    }
    
    func playStart() {
        WKInterfaceDevice.current().play(.start)
    }
    
    func playStop() {
        WKInterfaceDevice.current().play(.stop)
    }
    
    func playDirectionUp() {
        WKInterfaceDevice.current().play(.directionUp)
    }
    
    func playRetry() {
        WKInterfaceDevice.current().play(.retry)
    }
    
    func playFailure() {
        WKInterfaceDevice.current().play(.failure)
    }
}
