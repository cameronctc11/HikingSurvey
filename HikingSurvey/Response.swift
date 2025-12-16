//
//  Response.swift
//  HikingSurvey
//
//  Created by McKenzie, Cameron - Student on 12/15/25.
//

import Foundation

struct Response: Identifiable {
    var id = UUID()
    var text: String
    var score: Double
    
    var sentiment: Sentiment {
        Sentiment(score)
    }
    
    static let sampleResponses: [String] = [
        "Social media helps me stay connected with people I care about, even when we’re busy.",
        "I feel like social media creates too much pressure and comparison.",
        "It can be fun and entertaining, but I have to limit how much time I spend on it.",
        "Social media is great for discovering new ideas and communities.",
        "I don’t hate it, but it definitely affects my mood more than I’d like.",
        "It’s addictive and distracting, and sometimes I feel worse after scrolling.",
        "I like social media for inspiration, but not for constantly comparing lives."
    ]
}
