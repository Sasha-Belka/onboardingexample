//
//  SubscriptionService.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import Foundation
import StoreKit

enum StoreError: Error {
    case failedVerification
}

final class SubscriptionService: ObservableObject {
    static let shared = SubscriptionService()
    
    private init() { }
    
    // MARK: - Properties
    @Published var errorMessage: String? = nil
    private var updatesTask: Task<Void, Never>?
    private let subscriptionProductIDs: [String] = [
        "com.cabanGameStudio.cuttyAlias.monthSubscription"
    ]
    var availableSubscriptions: [Product] = []
    var isSubscribed: Bool = false
    
    // MARK: - Public
    
    func requestProducts() async {
        do {
            let storeProducts = try await Product.products(for: subscriptionProductIDs)
            availableSubscriptions = storeProducts
        } catch {
            errorMessage = "Error with loading products: \(error.localizedDescription)"
        }
    }

    func purchase(_ product: Product) async {
        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                let transaction = try checkVerified(verification)
                await transaction.finish()
                await updateSubscriptionStatus()
            case .userCancelled:
                print("User Cancelled Error")
            case .pending:
                print("Pending subscription")
            default:
                break
            }
        } catch {
            errorMessage = "Error Purchase: \(error.localizedDescription)"
        }
    }

    func updateSubscriptionStatus() async {
        do {
            for await result in Transaction.currentEntitlements {
                let transaction = try checkVerified(result)
                if subscriptionProductIDs.contains(transaction.productID) {
                    isSubscribed = true
                    return
                }
            }
            isSubscribed = false
        } catch {
            errorMessage = "Error with checking products: \(error.localizedDescription)"
            isSubscribed = false
        }
    }
    
    func startTransactionListener() {
        if updatesTask != nil { return }

        updatesTask = Task.detached(priority: .background) {
            for await verificationResult in Transaction.updates {
                do {
                    let transaction = try self.checkVerified(verificationResult)
                    await transaction.finish()
                    await self.updateSubscriptionStatus()
                } catch {
                    print("Transaction verification failed: \(error)")
                }
            }
        }
    }
    
    // MARK: - Private
    
    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified:
            throw StoreError.failedVerification
        case .verified(let safe):
            return safe
        }
    }
}
