//
//  QuickAddButton.swift
//  HealthTracker
//
//  Created by Wendell Richards on 2/19/26.
//
import SwiftUI

// MARK: - Quick Add Button Component
/// Design Principle: Clear, tappable targets for small screens
struct QuickAddButton: View {
    let icon: String
    let label: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .bold))
            Text(label)
                .font(.system(size: 10))
        }
        .foregroundColor(color)
        .frame(width: 70, height: 50)
        .background(color.opacity(0.2))
        .cornerRadius(12)
    }
}
