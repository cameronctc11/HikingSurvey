//
//  Sentiment.swift
//  HikingSurvey
//
//  Created by McKenzie, Cameron - Student on 12/15/25.
//

import Foundation
import SwiftUI
import Charts

enum Sentiment: String, Plottable {
    case positive = "Positive"
    case negative = "Negative"
    case moderate = "Moderate"
    
    init(_ score: Double) {
        if score > 0.2 {
            self = .positive
        } else if score < -0.2 {
            self = .negative
        } else {
            self = .moderate
        }
    }
    
    var icon: String {
        switch self {
        case .positive:
            return "chevron.up.2"
        case .negative:
            return "chevron.down.2"
        case .moderate:
            return "minus"
        }
    }
    
    var sentimentColor: Color {
        switch self {
        case .positive:
            return .orange
        case .negative:
            return .blue
        case .moderate:
            return .teal
        }
    }
}
