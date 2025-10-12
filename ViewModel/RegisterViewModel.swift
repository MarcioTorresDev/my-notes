//
//  RegisterViewModel.swift
//  My Notes
//
//  Created by Márcio Torres on 25/09/25.
//

import Foundation

class RegisterViewModel {
    
    private let authService: AuthService
    
    init(authService: AuthService = AuthService()) {
        self.authService = authService
    }
    
    func createAccount(email: String, password: String) async -> Result<Void, Error> {
        do {
            _ = try await authService.registerUser(email: email, password: password)
            return .success(())
        } catch {
            return .failure(error)
        }
    }
    
}
