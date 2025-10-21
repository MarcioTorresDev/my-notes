//
//  AuthService.swift
//  My Notes
//
//  Created by Márcio Torres on 25/09/25.
//

import Foundation
import FirebaseAuth

class AuthService {
    
    func registerUser(email: String, password: String) async throws -> FirebaseAuth.User {
        let result = try await Auth.auth().createUser(withEmail: email, password: password)
        return result.user
    }
    
    func loginUSer(email: String, password: String) async throws -> FirebaseAuth.User {
        let result = try await Auth.auth().signIn(withEmail: email, password: password)
        return result.user
    }
    
}
