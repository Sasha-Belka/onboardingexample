//
//  NetworkRequest.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import Foundation

struct NetworkRequest {
    let endpoint: String
    let method: String
    let body: Data?
    let headers: [String: String]
    let queryParams: [String: String]?
    
    init(endpoint: String, method: String = "GET", body: Data? = nil, headers: [String: String] = [:], queryParams: [String: String]? = nil) {
        self.endpoint = endpoint
        self.method = method
        self.body = body
        self.headers = headers
        self.queryParams = queryParams
    }
}
