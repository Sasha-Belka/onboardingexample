//
//  NetworkError.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case requestFailed
    case decodingError
    case serverError(statusCode: Int)
}
