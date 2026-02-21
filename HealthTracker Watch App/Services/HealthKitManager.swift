//
//  HealthKitManager.swift
//  HealthTracker
//
//  Created by Wendell Richards on 2/17/26.
//

import Foundation
import Combine
import HealthKit


class HealthKitManager {
    static let shared = HealthKitManager()
    
    private init() {}
    
    let healthStore = HKHealthStore()
    
    let heartRateType = HKQuantityType.quantityType(forIdentifier: .heartRate)!
    let heartRateUnit = HKUnit(from: "count/min") // BPMs
    
    var isHealthKitIsAvailable: Bool {
        HKHealthStore.isHealthDataAvailable()
    }
    
    
    //MARK:- Deal with Authorization
    func requestAuthorization() async throws{
        let typesToRead: Set<HKObjectType> = [heartRateType]
        
        let typesToWrite: Set<HKSampleType> = []
        
        try await self.healthStore.requestAuthorization(toShare: typesToWrite, read: typesToRead)
    }
    
    func checkAuthorizationStatus() -> HKAuthorizationStatus {
        healthStore.authorizationStatus(for: heartRateType)
    }
    
    // MARK: - Query
    
    func fetchLatestHeartRate() async throws -> Double? {
        return try await withCheckedThrowingContinuation { continuation in
            let sortDescriptorForStartDate = NSSortDescriptor(
                key: HKSampleSortIdentifierStartDate,
                ascending: false
                )
            
            let query = HKSampleQuery(
                sampleType: heartRateType,
                predicate: nil,
                limit: 1,
                sortDescriptors: [sortDescriptorForStartDate]
            ){ query, samples, error in
                if let error = error {
                    continuation.resume(throwing: error)
                    return
                }
                
                guard let sample = samples?.first as? HKQuantitySample else {
                    let noSampleError = NSError(domain: "No sample", code: 0, userInfo: nil)
                    continuation.resume(returning: 0)
                    return
                }
                
                let bpm = sample.quantity.doubleValue(for: self.heartRateUnit)
                continuation.resume(returning: bpm)
            }
            healthStore.execute(query)
        }
    }
}
