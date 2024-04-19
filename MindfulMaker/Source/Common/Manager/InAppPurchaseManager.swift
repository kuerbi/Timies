//
//  InAppPurchaseManager.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 16.04.24.
//

import Foundation
import StoreKit

enum Product: String, CaseIterable {
    case premium = "com.baumapps.timies.premium2"
}

final class InAppPurchaseManager: NSObject, SKProductsRequestDelegate, SKPaymentTransactionObserver, SKRequestDelegate {
    static let shared = InAppPurchaseManager()

    var products = [SKProduct]()
    var completion: ((Bool) -> Void)?
    
    func verifyPurchases() {
        print(#function)
        SKPaymentQueue.default().add(self)

        Product.allCases.forEach({
            UserDefaults.standard.removeObject(forKey: $0.rawValue)
        })
        
        Task {
            let currentEntitlements = Transaction.currentEntitlements
    
            for await result in currentEntitlements {
                switch result {
                    case .unverified(_, _):
                            break
                    case .verified(let transaction):
                        if let product = Product(rawValue: transaction.productID) {
                            UserDefaults.standard.setValue(true, forKey: product.rawValue)
                            print("Verify Premium purchase")
                        }
                    }
            }
        }
    }
    
    public func fetchProducts(completion: ((Bool) -> Void)? = nil) {
        print(#function)
        
        let request = SKProductsRequest(productIdentifiers:
           Set(Product.allCases.compactMap({ $0.rawValue }))
        )
        
        self.completion = completion
        
        request.delegate = self
        SKPaymentQueue.default().add(self)
        request.start()
    }
    
    public func restorePurchases() {
        print(#function)
        SKPaymentQueue.default().add(self)
        SKPaymentQueue.default().restoreCompletedTransactions()
    }
        
    public func hasPurchased(product: Product) -> Bool {
        return UserDefaults.standard.bool(forKey: product.rawValue)
    }
    
    public func purchase(product: Product, completion: ((Bool) -> Void)? = nil) {
        // Check if user can make payments
        guard SKPaymentQueue.canMakePayments() else {
            print("Cannot make payments")
            return
        }
                
        guard let storeKitProduct = products.first(where: { $0.productIdentifier == product.rawValue }) else {
            print("Product \(product.rawValue) not found")
            
            completion?(false)
            return
        }
        
        self.completion = completion
        
        // Start Payment request
        let paymentRequest = SKPayment(product: storeKitProduct)
        
        SKPaymentQueue.default().add(self)
        SKPaymentQueue.default().add(paymentRequest)
    }
        
    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
        print(#function)
        print("num prodcuts \(response.products.count)")
        self.products = response.products
    }
    
    func paymentQueue(_ queue: SKPaymentQueue, updatedTransactions transactions: [SKPaymentTransaction]) {
        print(#function)
        transactions.forEach {
            switch $0.transactionState {
                case .purchased:
                    handlePurchasedProduct($0)
                case .failed:
                    handleFailedTransaction($0)
                case .restored:
                    handleRestoredTransaction($0)
                case .deferred, .purchasing:
                    break
                @unknown default:
                    break
                }
        }
    }
    
    private func handlePurchasedProduct(_ transaction: SKPaymentTransaction) {
        print(#function)
        let productIdentifier = transaction.payment.productIdentifier
        
        if let product = Product(rawValue: productIdentifier) {
            UserDefaults.standard.set(true, forKey: product.rawValue)
            completion?(true)
            deliverPurchaseNotificationFor(product: product)
        }
        
        // Finish the transaction
        SKPaymentQueue.default().finishTransaction(transaction)
    }
    
    private func handleFailedTransaction(_ transaction: SKPaymentTransaction) {
        print(#function)
        SKPaymentQueue.default().finishTransaction(transaction)
    }
    
    private func handleRestoredTransaction(_ transaction: SKPaymentTransaction) {
        print(#function)
        
        let productIdentifier = transaction.payment.productIdentifier
        
        if let product = Product(rawValue: productIdentifier) {
            let hasPremium = UserDefaults.standard.bool(forKey: product.rawValue)
            
            if !hasPremium {
                NotificationCenter.default.post(name: K.Notifications.inAppRestoredNotification, object: product)
            }
            
            UserDefaults.standard.set(true, forKey: product.rawValue)
            
        }
                
        SKPaymentQueue.default().finishTransaction(transaction)
    }
    
    private func deliverPurchaseNotificationFor(product: Product?) {
        guard let product = product else { return }
            
        NotificationCenter.default.post(name: K.Notifications.inAppPurchasedNotification, object: product)
    }
}
