//
//  HomeView.swift
//  AuthApp
//
//  Created by Alexander Newton on 4/18/26.
//

import SwiftUI
import FirebaseAuth

struct HomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "person.crop.circle.badge.checkmark")
                    .font(.system(size: 70))
                    .foregroundColor(.green)

                Text("Welcome!")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                if let email = authViewModel.user?.email {
                    Text("Logged in as:")
                        .foregroundColor(.secondary)

                    Text(email)
                        .fontWeight(.semibold)
                }

                Button {
                    authViewModel.signOut()
                } label: {
                    Text("Logout")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.top, 12)

                Spacer()
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}
