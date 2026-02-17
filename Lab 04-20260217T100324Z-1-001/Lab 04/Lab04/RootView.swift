//
//  RootView.swift
//  Lab04
//
//  Created by macos on 17/2/26.
//

import Foundation
import SwiftUI

struct RootView: View {
    @EnvironmentObject var viewModel: AuthViewModel
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack {
            if viewModel.isSignedIn {
                // If user is signed in, go to notes
                ContentView()
            } else {
                // Login / Signup screen
                VStack {
                    Text("Login / Sign Up")
                        .font(.title)
                        .padding()

                    TextField("Email", text: $email)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()

                    SecureField("Password", text: $password)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()

                    HStack {
                        Button("Sign In") {
                            viewModel.signIn(email: email, password: password)
                        }
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)

                        Button("Sign Up") {
                            viewModel.signUp(email: email, password: password)
                        }
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    }
                }
                .padding()
            }
        }
    }
}
