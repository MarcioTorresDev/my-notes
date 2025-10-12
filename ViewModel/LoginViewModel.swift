//
//  LoginViewModel.swift
//  My Notes
//
//  Created by Márcio Torres on 25/09/25.
//

import Foundation

class LoginViewModel {
    
    private let authService: AuthService
    
    init(authService: AuthService = AuthService()) {
        self.authService = authService
    }
    
    func accessAccount(email: String, password: String) async -> Result<Void, Error> {
        do {
            _ = try await authService.loginUser(email: email, password: password)
            return .success(())
        } catch {
            return .failure(error)
        }
    }
    
}
