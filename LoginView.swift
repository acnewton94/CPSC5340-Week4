//
//  LoginView.swift
//  AuthApp
//
//  Created by Alexander Newton on 4/18/26.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Spacer()

                Image(systemName: "lock.shield.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.blue)

                Text(authViewModel.isLoginMode ? "Login" : "Create Account")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                VStack(spacing: 14) {
                    TextField("Email", text: $authViewModel.email)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                    SecureField("Password", text: $authViewModel.password)
                        .padding()
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                if !authViewModel.errorMessage.isEmpty {
                    Text(authViewModel.errorMessage)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                }

                Button {
                    Task {
                        if authViewModel.isLoginMode {
                            await authViewModel.signIn()
                        } else {
                            await authViewModel.signUp()
                        }
                    }
                } label: {
                    Text(authViewModel.isLoginMode ? "Login" : "Sign Up")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                Button {
                    authViewModel.errorMessage = ""
                    authViewModel.isLoginMode.toggle()
                } label: {
                    Text(authViewModel.isLoginMode
                         ? "Need an account? Sign Up"
                         : "Already have an account? Login")
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Firebase Auth")
        }
    }
}
