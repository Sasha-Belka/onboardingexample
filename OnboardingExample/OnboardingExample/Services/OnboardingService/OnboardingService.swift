//
//  OnboardingService.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import SwiftUI

protocol IOnboardingService {
    func getOnboarding() async throws -> OnboardingResponse
}

final class OnboardingService: IOnboardingService {

    // Dependencies
    private let networkService: INetworkService

    // MARK: - Initialization

    init(
        networkService: INetworkService = NetworkService()
    ) {
        self.networkService = networkService
    }

    // MARK: - IUsersService
    
    func getOnboarding() async throws -> OnboardingResponse {
        do {
            let result: OnboardingResponse = try await networkService.request(
                .init(
                    endpoint: "/onboarding"
                )
            )
                        
            return result
        } catch {
            throw error
        }
    }
}
