//
//  OnboardingResponse.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import Foundation

struct OnboardingResponse: Decodable {
    let items: [OnboardingItem]
}

struct OnboardingItem: Identifiable, Decodable, Hashable {
    let id: Int
    let question: String
    let answers: [String]
}
