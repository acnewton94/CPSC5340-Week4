//
//  AuthViewModel.swift
//  AuthApp
//
//  Created by Alexander Newton on 4/18/26.
//

import Foundation
import Combine
import FirebaseAuth

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var user: User?
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var errorMessage: String = ""
    @Published var isLoginMode: Bool = true

    private var authStateHandle: AuthStateDidChangeListenerHandle?

    init() {
        listenForAuthState()
    }

    func listenForAuthState() {
        guard authStateHandle == nil else { return }

        authStateHandle = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            self?.user = user
        }
    }

    func signUp() async {
        errorMessage = ""

        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter an email and password."
            return
        }

        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            user = result.user
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func signIn() async {
        errorMessage = ""

        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter an email and password."
            return
        }

        do {
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            user = result.user
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func signOut() {
        errorMessage = ""

        do {
            try Auth.auth().signOut()
            user = nil
            email = ""
            password = ""
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
