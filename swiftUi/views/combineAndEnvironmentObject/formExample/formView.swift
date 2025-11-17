//
//  formView.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import SwiftUI

struct formView: View {
    @StateObject private var viewModel = RegistrationViewModel()
    var body: some View {
        Form {
                    Section(header: Text("Username")) {
                        TextField("Enter username", text: $viewModel.username)
                        if !viewModel.isUsernameValid {
                            Text("Username must be at least 3 characters")
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                    }

                    Section(header: Text("Email")) {
                        TextField("Enter email", text: $viewModel.email)
                            .keyboardType(.emailAddress)
                        if !viewModel.isEmailValid {
                            Text("Enter a valid email")
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                    }

                    Section(header: Text("Password")) {
                        SecureField("Enter password", text: $viewModel.password)
                        if !viewModel.isPasswordValid {
                            Text("Password must be at least 6 characters")
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                    }

                    Section {
                        Button(action: {
                            print("Registered!")
                        }) {
                            Text("Sign Up")
                                .frame(maxWidth: .infinity)
                        }
                        .disabled(!viewModel.canSubmit)
                    }
                }
                .navigationTitle("Register")
    }
}

#Preview {
    formView()
}
