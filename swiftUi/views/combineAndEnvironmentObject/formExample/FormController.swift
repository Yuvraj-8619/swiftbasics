//
//  FormController.swift
//  swiftUi
//
//  Created by Deorwine 27 on 17/11/25.
//

import Foundation


import Foundation
import Combine

class RegistrationViewModel: ObservableObject {

    // MARK: - User Inputs
    @Published var username: String = ""
    @Published var email: String = ""
    @Published var password: String = ""

    // MARK: - Validation Outputs
    @Published var isUsernameValid: Bool = false
    @Published var isEmailValid: Bool = false
    @Published var isPasswordValid: Bool = false

    // MARK: - Form Submit Availability
    @Published var canSubmit: Bool = false

    // Store Combine pipelines
    private var cancellables = Set<AnyCancellable>()

    init() {
        setupValidation()
    }

    private func setupValidation() {

        // Username Validation (min 3 characters)
        $username
            .map { $0.count >= 3 }
            .assign(to: \.isUsernameValid, on: self)
            .store(in: &cancellables)

        // Email Validation (simple check)
        $email
            .map { email in
                email.contains("@") && email.contains(".")
            }
            .assign(to: \.isEmailValid, on: self)
            .store(in: &cancellables)

        // Password Validation (min 6 characters)
        $password
            .map { $0.count >= 6 }
            .assign(to: \.isPasswordValid, on: self)
            .store(in: &cancellables)

        // Combine All Validations
        Publishers.CombineLatest3($isUsernameValid, $isEmailValid, $isPasswordValid)
            .map { userValid, emailValid, passValid in
                return userValid && emailValid && passValid
            }
            .assign(to: \.canSubmit, on: self)
            .store(in: &cancellables)
    }
}
