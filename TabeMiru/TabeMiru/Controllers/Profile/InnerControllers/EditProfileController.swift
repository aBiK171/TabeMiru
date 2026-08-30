//
//  EditProfileController.swift
//  TabeMiru
//

import UIKit

final class EditProfileController: BaseController {

    // MARK: - Data

    private let networkService = NetworkService()

    private var profile: ProfileResponse?

    private var selectedAvatar: UIImage?

    // MARK: - UI

    private let scrollView = UIScrollView()

    private let contentView = UIView()

    // MARK: Back Button

    private let backButton: UIButton = {

        let button = UIButton(type: .system)

        button.setImage(
            UIImage(systemName: "chevron.left"),
            for: .normal
        )

        button.tintColor =
            UIColor(named: "on-surface-variant")

        return button
    }()

    // MARK: Title

    private let titleLabel: UILabel = {

        let label = UILabel()

        label.text =
            "profile_edit".localized

        label.font =
            Resources.Fonts.Manrope.semiBold(
                size: 28
            )

        label.textColor =
            UIColor(named: "on-surface")

        return label
    }()

    // MARK: Avatar

    private let avatarImageView: UIImageView = {

        let imageView = UIImageView()

        imageView.contentMode =
            .scaleAspectFill

        imageView.clipsToBounds =
            true

        imageView.backgroundColor =
            UIColor(named: "inActive")

        imageView.layer.cornerRadius =
            60

        imageView.isUserInteractionEnabled =
            true

        return imageView
    }()

    private let changeAvatarLabel: UILabel = {

        let label = UILabel()

        label.text =
            "profile_change_photo".localized

        label.font =
            Resources.Fonts.Manrope.semiBold(
                size: 14
            )

        label.textColor =
            UIColor(named: "primary")

        label.textAlignment =
            .center

        return label
    }()

    // MARK: Fields

    private let firstNameTextField: UITextField = {

        let textField = UITextField()

        textField.placeholder =
            "profile_first_name".localized

        textField.font =
            Resources.Fonts.Manrope.regular(
                size: 16
            )

        textField.backgroundColor =
            UIColor(named: "inActive")

        textField.layer.cornerRadius =
            12

        textField.setLeftPadding(16)

        return textField
    }()

    private let lastNameTextField: UITextField = {

        let textField = UITextField()

        textField.placeholder =
            "profile_last_name".localized

        textField.font =
            Resources.Fonts.Manrope.regular(
                size: 16
            )

        textField.backgroundColor =
            UIColor(named: "inActive")

        textField.layer.cornerRadius =
            12

        textField.setLeftPadding(16)

        return textField
    }()

    // MARK: Save

    private let saveButton: UIButton = {

        let button = UIButton(type: .system)

        button.setTitle(
            "profile_save".localized,
            for: .normal
        )

        button.titleLabel?.font =
            Resources.Fonts.Manrope.semiBold(
                size: 16
            )

        button.setTitleColor(
            UIColor(named: "whiteColor"),
            for: .normal
        )

        button.backgroundColor =
            UIColor(named: "primary")

        button.layer.cornerRadius =
            14

        return button
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {

        super.viewDidLoad()

        navigationController?
            .setNavigationBarHidden(
                true,
                animated: false
            )

        setupGestures()

        loadProfile()
    }

    // MARK: - Add Views

    override func addViews() {

        view.addSubview(
            scrollView
        )

        scrollView.addSubview(
            contentView
        )

        contentView.addSubview(
            backButton
        )

        contentView.addSubview(
            titleLabel
        )

        contentView.addSubview(
            avatarImageView
        )

        contentView.addSubview(
            changeAvatarLabel
        )

        contentView.addSubview(
            firstNameTextField
        )

        contentView.addSubview(
            lastNameTextField
        )

        contentView.addSubview(
            saveButton
        )

        backButton.addTarget(
            self,
            action: #selector(backButtonTapped),
            for: UIControl.Event.touchUpInside
        )

        saveButton.addTarget(
            self,
            action: #selector(saveButtonTapped),
            for: UIControl.Event.touchUpInside
        )
    }

    // MARK: - Layout

    override func layoutViews() {

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        backButton.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        avatarImageView.translatesAutoresizingMaskIntoConstraints = false
        changeAvatarLabel.translatesAutoresizingMaskIntoConstraints = false

        firstNameTextField.translatesAutoresizingMaskIntoConstraints = false
        lastNameTextField.translatesAutoresizingMaskIntoConstraints = false

        saveButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            // MARK: Scroll

            scrollView.topAnchor.constraint(
                equalTo:
                    view.safeAreaLayoutGuide.topAnchor
            ),

            scrollView.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor
            ),

            scrollView.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor
            ),

            scrollView.bottomAnchor.constraint(
                equalTo:
                    view.bottomAnchor
            ),

            // MARK: Content

            contentView.topAnchor.constraint(
                equalTo:
                    scrollView.contentLayoutGuide.topAnchor
            ),

            contentView.leadingAnchor.constraint(
                equalTo:
                    scrollView.contentLayoutGuide.leadingAnchor
            ),

            contentView.trailingAnchor.constraint(
                equalTo:
                    scrollView.contentLayoutGuide.trailingAnchor
            ),

            contentView.bottomAnchor.constraint(
                equalTo:
                    scrollView.contentLayoutGuide.bottomAnchor
            ),

            contentView.widthAnchor.constraint(
                equalTo:
                    scrollView.frameLayoutGuide.widthAnchor
            ),

            // MARK: Back

            backButton.topAnchor.constraint(
                equalTo:
                    contentView.topAnchor,
                constant: 24
            ),

            backButton.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            backButton.widthAnchor.constraint(
                equalToConstant: 44
            ),

            backButton.heightAnchor.constraint(
                equalToConstant: 44
            ),

            // MARK: Title

            titleLabel.topAnchor.constraint(
                equalTo:
                    backButton.bottomAnchor,
                constant: 16
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            titleLabel.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            // MARK: Avatar

            avatarImageView.topAnchor.constraint(
                equalTo:
                    titleLabel.bottomAnchor,
                constant: 28
            ),

            avatarImageView.centerXAnchor.constraint(
                equalTo:
                    contentView.centerXAnchor
            ),

            avatarImageView.widthAnchor.constraint(
                equalToConstant: 120
            ),

            avatarImageView.heightAnchor.constraint(
                equalToConstant: 120
            ),

            // MARK: Change Photo

            changeAvatarLabel.topAnchor.constraint(
                equalTo:
                    avatarImageView.bottomAnchor,
                constant: 10
            ),

            changeAvatarLabel.centerXAnchor.constraint(
                equalTo:
                    contentView.centerXAnchor
            ),

            // MARK: First Name

            firstNameTextField.topAnchor.constraint(
                equalTo:
                    changeAvatarLabel.bottomAnchor,
                constant: 28
            ),

            firstNameTextField.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            firstNameTextField.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            firstNameTextField.heightAnchor.constraint(
                equalToConstant: 54
            ),

            // MARK: Last Name

            lastNameTextField.topAnchor.constraint(
                equalTo:
                    firstNameTextField.bottomAnchor,
                constant: 14
            ),

            lastNameTextField.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            lastNameTextField.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            lastNameTextField.heightAnchor.constraint(
                equalToConstant: 54
            ),

            // MARK: Save

            saveButton.topAnchor.constraint(
                equalTo:
                    lastNameTextField.bottomAnchor,
                constant: 24
            ),

            saveButton.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            saveButton.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            saveButton.heightAnchor.constraint(
                equalToConstant: 54
            ),

            saveButton.bottomAnchor.constraint(
                equalTo:
                    contentView.bottomAnchor,
                constant: -30
            )
        ])
    }

    // MARK: - Configure

    override func configure() {

        super.configure()

        view.backgroundColor =
            UIColor(named: "background")
    }
}

// MARK: - Private

private extension EditProfileController {

    // MARK: Gestures

    func setupGestures() {

        let tap =
            UITapGestureRecognizer(
                target: self,
                action: #selector(avatarTapped)
            )

        avatarImageView.addGestureRecognizer(
            tap
        )

        changeAvatarLabel.isUserInteractionEnabled =
            true

        let labelTap =
            UITapGestureRecognizer(
                target: self,
                action: #selector(avatarTapped)
            )

        changeAvatarLabel.addGestureRecognizer(
            labelTap
        )
    }

    // MARK: Load Profile

    func loadProfile() {

        Task {

            do {

                let profile =
                    try await networkService
                    .fetchProfile()

                await MainActor.run {

                    self.profile =
                        profile

                    self.firstNameTextField.text =
                        profile.firstName

                    self.lastNameTextField.text =
                        profile.lastName

                    self.loadAvatar(
                        from: profile.avatarURL
                    )
                }

            } catch {

                print(
                    "❌ Failed to load profile:",
                    error
                )
            }
        }
    }

    // MARK: Avatar

    func loadAvatar(
        from urlString: String?
    ) {

        guard
            let urlString,
            !urlString.isEmpty
        else {

            setDefaultAvatar()

            return
        }

        ImageLoader.shared.load(
            from: urlString
        ) { [weak self] image in

            guard let self else {
                return
            }

            DispatchQueue.main.async {

                if let image {

                    self.avatarImageView.image =
                        image

                } else {

                    self.setDefaultAvatar()
                }
            }
        }
    }

    func setDefaultAvatar() {

        avatarImageView.image =
            UIImage(
                named: "user"
            )
    }

    // MARK: Picker

    @objc
    func avatarTapped() {

        let picker =
            UIImagePickerController()

        picker.sourceType =
            .photoLibrary

        picker.allowsEditing =
            true

        picker.delegate =
            self

        present(
            picker,
            animated: true
        )
    }

    // MARK: Back

    @objc
    func backButtonTapped() {

        navigationController?
            .popViewController(
                animated: true
            )
    }

    // MARK: Save

    @objc
    func saveButtonTapped() {

        let firstName =
            firstNameTextField.text?
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            ) ?? ""

        let lastName =
            lastNameTextField.text?
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            ) ?? ""

        guard !firstName.isEmpty else {

            showError(
                message:
                    "profile_first_name_required".localized
            )

            return
        }

        saveButton.isEnabled =
            false

        Task {

            do {

                // 1. Update name

                var updatedProfile =
                    try await networkService
                    .updateProfile(
                        firstName: firstName,
                        lastName: lastName
                    )

                // 2. Upload avatar if selected

                if let selectedAvatar {

                    guard
                        let imageData =
                            selectedAvatar.jpegData(
                                compressionQuality: 0.8
                            )
                    else {

                        throw NetworkError.serverError(
                            "profile_failed_prepare_avatar".localized
                        )
                    }

                    updatedProfile =
                        try await networkService
                        .uploadAvatar(
                            imageData: imageData
                        )
                }

                await MainActor.run {

                    self.saveButton.isEnabled =
                        true

                    self.profile =
                        updatedProfile

                    self.showSuccess()
                }

            } catch {

                print(
                    "❌ Update profile failed:",
                    error
                )

                await MainActor.run {

                    self.saveButton.isEnabled =
                        true

                    self.showError(
                        message:
                            "Failed to update profile."
                    )
                }
            }
        }
    }

    // MARK: Alerts

    func showSuccess() {

        let alert =
            UIAlertController(
                title: "common_success".localized,
                message:
                    "profile_update_success".localized,
                preferredStyle: .alert
            )

        alert.addAction(
            UIAlertAction(
                title: "common_ok".localized,
                style: .default
            ) { [weak self] _ in

                self?
                    .navigationController?
                    .popViewController(
                        animated: true
                    )
            }
        )

        present(
            alert,
            animated: true
        )
    }

    func showError(
        message: String
    ) {

        let alert =
            UIAlertController(
                title: "common_error".localized,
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

// MARK: - UIImagePickerControllerDelegate

extension EditProfileController:
    UIImagePickerControllerDelegate,
    UINavigationControllerDelegate {

    func imagePickerController(
        _ picker: UIImagePickerController,
        didFinishPickingMediaWithInfo info:
            [UIImagePickerController.InfoKey: Any]
    ) {

        let image =
            (info[.editedImage] as? UIImage)
            ??
            (info[.originalImage] as? UIImage)

        if let image {

            selectedAvatar =
                image

            avatarImageView.image =
                image
        }

        picker.dismiss(
            animated: true
        )
    }

    func imagePickerControllerDidCancel(
        _ picker: UIImagePickerController
    ) {

        picker.dismiss(
            animated: true
        )
    }
}
