//
//  NetworkService.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import Foundation

protocol INetworkService {
    func request<T: Decodable>(_ request: NetworkRequest) async throws -> T
}

final class NetworkService: INetworkService {
    
    private let baseURL: String = "https://test-ios.universeapps.limited"
    
    func request<T: Decodable>(_ request: NetworkRequest) async throws -> T {
        guard var urlComponents = URLComponents(string: baseURL + request.endpoint) else {
            throw NetworkError.invalidURL
        }
        
        if let queryParams = request.queryParams {
            urlComponents.queryItems = queryParams.map { URLQueryItem(name: $0.key, value: $0.value) }
        }
        
        guard let url = urlComponents.url else {
            throw NetworkError.invalidURL
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method
        urlRequest.httpBody = request.body
        request.headers.forEach { urlRequest.setValue($1, forHTTPHeaderField: $0) }
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.requestFailed
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError(statusCode: httpResponse.statusCode)
        }
        
        do {
            let decodedData = try JSONDecoder().decode(T.self, from: data)
            return decodedData
        } catch {
            throw NetworkError.decodingError
        }
    }
}

