//
//  SignUpController.swift
//  TabeMiru
//

import UIKit

final class SignUpController: UIViewController {

    // MARK: - UI

    private let backgroundImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "restaurantBg")
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()

    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "restaurantLogo")
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let nameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Name"
        textField.borderStyle = .roundedRect

        textField.backgroundColor = .white
        textField.textColor = .black
        textField.tintColor = UIColor(named: "primary")

        textField.autocapitalizationType = .words
        textField.autocorrectionType = .no

        textField.layer.cornerRadius = 14
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.systemGray4.cgColor

        return textField
    }()

    private let usernameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Username"
        textField.borderStyle = .roundedRect

        textField.backgroundColor = .white
        textField.textColor = .black
        textField.tintColor = UIColor(named: "primary")

        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no

        textField.layer.cornerRadius = 14
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.systemGray4.cgColor

        return textField
    }()

    private let emailTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Email"
        textField.borderStyle = .roundedRect

        textField.backgroundColor = .white
        textField.textColor = .black
        textField.tintColor = UIColor(named: "primary")

        textField.keyboardType = .emailAddress
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no

        textField.layer.cornerRadius = 14
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.systemGray4.cgColor

        return textField
    }()

    private let passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Password"
        textField.borderStyle = .roundedRect

        textField.backgroundColor = .white
        textField.textColor = .black
        textField.tintColor = UIColor(named: "primary")

        textField.isSecureTextEntry = true

        textField.layer.cornerRadius = 14
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.systemGray4.cgColor

        return textField
    }()

    private let confirmPasswordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Confirm password"
        textField.borderStyle = .roundedRect

        textField.backgroundColor = .white
        textField.textColor = .black
        textField.tintColor = UIColor(named: "primary")

        textField.isSecureTextEntry = true

        textField.layer.cornerRadius = 14
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.systemGray4.cgColor

        return textField
    }()

    private let signupButton: UIButton = {
        let button = UIButton(type: .system)

        button.setTitle(
            "Sign Up",
            for: .normal
        )

        button.titleLabel?.font = .systemFont(
            ofSize: 17,
            weight: .bold
        )

        button.backgroundColor = UIColor(
            named: "primary"
        )

        button.setTitleColor(
            .white,
            for: .normal
        )

        button.layer.cornerRadius = 14

        return button
    }()

    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(
            style: .medium
        )

        indicator.color = .white
        indicator.hidesWhenStopped = true

        return indicator
    }()

    private let loginButton: UIButton = {
        let button = UIButton(type: .system)

        let text = NSMutableAttributedString(
            string: "You already have an account? "
        )

        text.addAttributes(
            [
                .foregroundColor: UIColor.white,
                .font: UIFont.systemFont(ofSize: 16, weight: .medium)
            ],
            range: NSRange(location: 0, length: text.length)
        )

        let signUpText = NSAttributedString(
            string: "Sign In",
            attributes: [
                .foregroundColor: UIColor.systemOrange,
                .font: UIFont.systemFont(ofSize: 16, weight: .semibold)
            ]
        )

        text.append(signUpText)

        button.setAttributedTitle(
            text,
            for: .normal
        )

        return button
    }()
    
    

    // MARK: - Properties

    private let networkService = NetworkService()

    // MARK: - Lifecycle

    override func viewDidLoad() {

        super.viewDidLoad()

        setupUI()

        setupActions()

        let tapGesture = UITapGestureRecognizer(

            target: self,

            action: #selector(dismissKeyboard)

        )

        view.addGestureRecognizer(tapGesture)

    }
    
    // MARK: - Keyboard

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    // MARK: - Setup UI

    private func setupUI() {

        // Background

        view.addSubview(backgroundImageView)

        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            backgroundImageView.topAnchor.constraint(
                equalTo: view.topAnchor
            ),

            backgroundImageView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),

            backgroundImageView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),

            backgroundImageView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            )
        ])

        // Dark overlay

        let overlayView = UIView()
        overlayView.backgroundColor = UIColor.black.withAlphaComponent(0.28)

        view.addSubview(overlayView)

        overlayView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            overlayView.topAnchor.constraint(
                equalTo: view.topAnchor
            ),

            overlayView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),

            overlayView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),

            overlayView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            )
        ])

        // Scroll View

        let scrollView = UIScrollView()

        scrollView.showsVerticalScrollIndicator = false
        scrollView.alwaysBounceVertical = true
        scrollView.keyboardDismissMode = .interactive

        view.addSubview(scrollView)

        scrollView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),

            scrollView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),

            scrollView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),

            scrollView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            )
        ])

        // Content View

        let contentView = UIView()

        scrollView.addSubview(contentView)

        contentView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.topAnchor
            ),

            contentView.leadingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.leadingAnchor
            ),

            contentView.trailingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.trailingAnchor
            ),

            contentView.bottomAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.bottomAnchor
            ),

            contentView.widthAnchor.constraint(
                equalTo: scrollView.frameLayoutGuide.widthAnchor
            )
        ])

        // Logo

        contentView.addSubview(logoImageView)

        logoImageView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 15
            ),

            logoImageView.centerXAnchor.constraint(
                equalTo: contentView.centerXAnchor
            ),

            logoImageView.widthAnchor.constraint(
                equalToConstant: 300
            ),

            logoImageView.heightAnchor.constraint(
                equalToConstant: 150
            )
        ])

        // Card

        let cardView = UIView()

        cardView.backgroundColor = UIColor.white.withAlphaComponent(0.94)
        cardView.layer.cornerRadius = 24
        cardView.layer.masksToBounds = true

        contentView.addSubview(cardView)

        cardView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(
                equalTo: logoImageView.bottomAnchor,
                constant: 5
            ),

            cardView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 20
            ),

            cardView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -20
            )
        ])

        // Fields stack

        let fieldsStackView = UIStackView(
            arrangedSubviews: [
                nameTextField,
                usernameTextField,
                emailTextField,
                passwordTextField,
                confirmPasswordTextField,
                signupButton,
                activityIndicator
            ]
        )

        fieldsStackView.axis = .vertical
        fieldsStackView.spacing = 12
        fieldsStackView.alignment = .fill

        cardView.addSubview(fieldsStackView)

        fieldsStackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            fieldsStackView.topAnchor.constraint(
                equalTo: cardView.topAnchor,
                constant: 22
            ),

            fieldsStackView.leadingAnchor.constraint(
                equalTo: cardView.leadingAnchor,
                constant: 20
            ),

            fieldsStackView.trailingAnchor.constraint(
                equalTo: cardView.trailingAnchor,
                constant: -20
            ),

            fieldsStackView.bottomAnchor.constraint(
                equalTo: cardView.bottomAnchor,
                constant: -22
            ),

            nameTextField.heightAnchor.constraint(
                equalToConstant: 54
            ),

            usernameTextField.heightAnchor.constraint(
                equalToConstant: 54
            ),

            emailTextField.heightAnchor.constraint(
                equalToConstant: 54
            ),

            passwordTextField.heightAnchor.constraint(
                equalToConstant: 54
            ),

            confirmPasswordTextField.heightAnchor.constraint(
                equalToConstant: 54
            ),

            signupButton.heightAnchor.constraint(
                equalToConstant: 54
            ),

            activityIndicator.heightAnchor.constraint(
                equalToConstant: 20
            )
        ])

        // Login button

        contentView.addSubview(loginButton)

        loginButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            loginButton.topAnchor.constraint(
                equalTo: cardView.bottomAnchor,
                constant: 24
            ),

            loginButton.centerXAnchor.constraint(
                equalTo: contentView.centerXAnchor
            ),

            loginButton.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -30
            )
        ])
    }

    // MARK: - Actions

    private func setupActions() {

        signupButton.addTarget(
            self,
            action: #selector(signupTapped),
            for: .touchUpInside
        )

        loginButton.addTarget(
            self,
            action: #selector(loginTapped),
            for: .touchUpInside
        )
    }

    // MARK: - Signup

    @objc private func signupTapped() {

        // MARK: - Name

        let name = nameTextField.text?
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            ) ?? ""

        guard !name.isEmpty else {
            showError("Enter your name")
            return
        }

        // MARK: - Username

        let username = usernameTextField.text?
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            ) ?? ""

        guard !username.isEmpty else {
            showError("Enter username")
            return
        }

        guard username.count >= 3 else {
            showError(
                "Username must be at least 3 characters."
            )
            return
        }

        guard username.count <= 20 else {
            showError(
                "Username must be 20 characters or less."
            )
            return
        }

        let usernameRegex = "^[a-zA-Z0-9_]+$"

        guard username.range(
            of: usernameRegex,
            options: .regularExpression
        ) != nil else {

            showError(
                "Username can contain only letters, numbers and _."
            )

            return
        }

        // MARK: - Email

        let email = emailTextField.text?
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            ) ?? ""

        guard !email.isEmpty else {
            showError("Enter your email")
            return
        }

        let emailRegex =
            "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"

        guard email.range(
            of: emailRegex,
            options: .regularExpression
        ) != nil else {

            showError(
                "Enter a valid email address."
            )

            return
        }

        // MARK: - Password

        let password = passwordTextField.text ?? ""

        guard !password.isEmpty else {
            showError("Enter your password")
            return
        }

        guard password.count >= 8 else {
            showError(
                "Password must be at least 8 characters."
            )
            return
        }

        let passwordLetterRegex = ".*[A-Za-z].*"

        guard password.range(
            of: passwordLetterRegex,
            options: .regularExpression
        ) != nil else {

            showError(
                "Password must contain at least one letter."
            )

            return
        }

        let passwordNumberRegex = ".*[0-9].*"

        guard password.range(
            of: passwordNumberRegex,
            options: .regularExpression
        ) != nil else {

            showError(
                "Password must contain at least one number."
            )

            return
        }

        // MARK: - Confirm Password

        let confirmPassword =
            confirmPasswordTextField.text ?? ""

        guard !confirmPassword.isEmpty else {
            showError("Confirm your password")
            return
        }

        guard password == confirmPassword else {
            showError("Passwords do not match")
            return
        }

        // MARK: - Send Request

        signupButton.isEnabled = false
        activityIndicator.startAnimating()

        Task {

            do {

                let response =
                    try await networkService.signup(
                        username: username,
                        password: password,
                        email: email,
                        name: name
                    )

                SessionManager.shared.saveSession(
                    token: response.token,
                    userID: response.userID,
                    username: response.username,
                    name: response.name,
                    email: response.email
                )


                await MainActor.run {
                    self.openHome()
                }

            } catch {


                await MainActor.run {

                    self.signupButton.isEnabled = true
                    self.activityIndicator.stopAnimating()

                    self.showError(
                        "Could not create account."
                    )
                }
            }
        }
    }

    // MARK: - Login

    @objc private func loginTapped() {

        navigationController?.popViewController(
            animated: true
        )
    }

    // MARK: - Navigation

    private func openHome() {

        let tabBarController = TabBarController()

        guard let window = view.window else {
            return
        }

        UIView.transition(
            with: window,
            duration: 0.3,
            options: .transitionCrossDissolve,
            animations: {
                window.rootViewController =
                    tabBarController
            }
        )
    }

    // MARK: - Alert

    private func showError(
        _ message: String
    ) {

        let alert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(
                title: "OK",
                style: .default
            )
        )

        present(
            alert,
            animated: true
        )
    }
}
