//
//  QuoteOverlayView.swift
//  HealthTracker
//
//  Created by Wendell Richards on 2/17/26.
//

import SwiftUI

struct QuoteOverlayView: View {
    
    // MARK: - Properties
    let quote: MotivationalQuote?
    let isLoading: Bool
    let onDismiss: () -> Void
    
    // MARK: - Body
    var body: some View {
        ZStack {
            Color.black.opacity(0.85)
                .ignoresSafeArea()
            
            VStack(spacing: 12) {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                } else if let quote = quote {
                    // Quote icon
                    Image(systemName: "quote.opening")
                        .font(.title3)
                        .foregroundColor(.yellow)
                    
                    Text(quote.quote)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .lineLimit(4)
                    
                    Text("— \(quote.author)")
                        .font(.system(size: 11))
                        .foregroundColor(.gray)
                }
                
                Text("Tap to dismiss")
                    .font(.system(size: 10))
                    .foregroundColor(.gray.opacity(0.7))
                    .padding(.top, 8)
            }
            .padding(.horizontal, 12)
        }
        .onTapGesture {
            onDismiss()
        }
    }
}

// MARK: - Preview
#Preview {
    QuoteOverlayView(
        quote: MotivationalQuote(
            quote: "Every step counts towards your goal!",
            author: "Health Wisdom"
        ),
        isLoading: false,
        onDismiss: {}
    )
}
