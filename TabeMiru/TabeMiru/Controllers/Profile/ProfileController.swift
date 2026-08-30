//
//  ProfileController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 19/08/26.
//

import UIKit

// MARK: - Profile Controller

final class ProfileController: BaseController {

    // MARK: - Data

    private let networkService = NetworkService()

    private var profile: ProfileResponse?

    // MARK: - Scroll View

    private let scrollView: UIScrollView = {

        let scrollView = UIScrollView()

        scrollView.showsVerticalScrollIndicator = false
        scrollView.alwaysBounceVertical = true

        return scrollView
    }()

    private let contentView = UIView()

    // MARK: - Profile

    private let avatarImageView: UIImageView = {

        let imageView = UIImageView()

        imageView.image = UIImage(
            named: "user"
        )?.withRenderingMode(.alwaysTemplate)
        imageView.tintColor = UIColor(named: "on-surface-variant")

        imageView.contentMode = .scaleAspectFill

        imageView.backgroundColor =
            UIColor(named: "inActive")

        imageView.layer.cornerRadius = 56
        imageView.clipsToBounds = true

        imageView.layer.borderWidth = 3
        imageView.layer.borderColor =
            UIColor.white.cgColor

        return imageView
    }()

    private let editButton: UIButton = {

        let button = UIButton(type: .system)

        button.setImage(
            UIImage(systemName: "pencil"),
            for: .normal
        )

        button.tintColor = UIColor(named: "whiteColor")

        button.backgroundColor =
            UIColor(named: "primary")

        button.layer.cornerRadius = 18
        button.clipsToBounds = true

        return button
    }()

    private let nameLabel: UILabel = {

        let label = UILabel()

        label.font =
            Resources.Fonts.Manrope.semiBold(
                size: 26
            )

        label.textColor =
            UIColor(named: "on-surface")

        label.textAlignment = .center

        return label
    }()

    private let emailLabel: UILabel = {

        let label = UILabel()

        label.font =
            Resources.Fonts.Manrope.regular(
                size: 14
            )

        label.textColor =
            UIColor(named: "on-surface-variant")

        label.textAlignment = .center

        return label
    }()

    // MARK: - Activity

    private let activityTitleLabel: UILabel = {

        let label = UILabel()

        label.text =
            Resources.Strings.Profile.myActivity

        label.font =
            Resources.Fonts.Manrope.regular(
                size: 12
            )

        label.textColor =
            UIColor(named: "on-surface-variant")

        return label
    }()

    private let activityContainer: UIView = {

        let view = UIView()

        view.backgroundColor = .white
        view.layer.cornerRadius = 14

        return view
    }()

    private lazy var reviewsRow =
        createRow(
            icon: "text.bubble",
            title:
                Resources.Strings.Profile.myReviews
        )

    private lazy var restaurantsRow =
        createRow(
            icon: "fork.knife",
            title:
                Resources.Strings.Profile.myRestaurants
        )

    private lazy var savedRow =
        createRow(
            icon: "bookmark",
            title:
                Resources.Strings.Profile.saved
        )

    // MARK: - Settings

    private let settingsTitleLabel: UILabel = {

        let label = UILabel()

        label.text =
            Resources.Strings.Profile.settings

        label.font =
            Resources.Fonts.Manrope.regular(
                size: 12
            )

        label.textColor =
            UIColor(named: "on-surface-variant")

        return label
    }()

    private let settingsContainer: UIView = {

        let view = UIView()

        view.backgroundColor = .white
        view.layer.cornerRadius = 14

        return view
    }()

    private lazy var languageRow =
        createRow(
            icon: "globe",
            title:
                Resources.Strings.Profile.language,
            rightText:
                LocalizationManager.shared
                    .currentLanguage
                    .displayName
        )

    private lazy var notificationsRow =
        createRow(
            icon: "bell",
            title:
                Resources.Strings.Profile.notifications
        )

    // MARK: - Other

    private let otherTitleLabel: UILabel = {

        let label = UILabel()

        label.text =
            Resources.Strings.Profile.other

        label.font =
            Resources.Fonts.Manrope.regular(
                size: 12
            )

        label.textColor =
            UIColor(named: "on-surface-variant")

        return label
    }()

    private let otherContainer: UIView = {

        let view = UIView()

        view.backgroundColor = .white
        view.layer.cornerRadius = 14

        return view
    }()

    private lazy var aboutRow =
        createRow(
            icon: "info.circle",
            title:
                Resources.Strings.Profile.about
        )

    private lazy var logoutRow =
        createRow(
            icon:
                "rectangle.portrait.and.arrow.right",
            title:
                Resources.Strings.Profile.logout
        )

    // MARK: - Lifecycle

    override func viewDidLoad() {

        super.viewDidLoad()

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(languageDidChange),
            name: .languageDidChange,
            object: nil
        )
    }

    override func viewWillAppear(
        _ animated: Bool
    ) {

        super.viewWillAppear(animated)

        navigationController?
            .setNavigationBarHidden(
                true,
                animated: false
            )

        updateLocalization()

        fetchProfile()
    }

    override func viewWillDisappear(
        _ animated: Bool
    ) {

        super.viewWillDisappear(animated)

        navigationController?
            .setNavigationBarHidden(
                true,
                animated: false
            )
    }

    // MARK: - Fetch Profile

    private func fetchProfile() {

        Task {

            do {

                let profile =
                    try await networkService.fetchProfile()

                await MainActor.run {

                    let fullName =
                        "\(profile.firstName) \(profile.lastName)"
                            .trimmingCharacters(
                                in: .whitespacesAndNewlines
                            )

                    self.nameLabel.text =
                        fullName.isEmpty
                        ? "User"
                        : fullName

                    self.emailLabel.text =
                        profile.email

                    self.loadAvatar(
                        from: profile.avatarURL
                    )
                }

            } catch {

                print(
                    "❌ Profile failed:",
                    error
                )
            }
        }
    }

    // MARK: - Update Profile UI

    private func updateProfileUI(
        _ profile: ProfileResponse
    ) {

        let fullName =
            "\(profile.firstName) \(profile.lastName)"
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )

        nameLabel.text =
            fullName.isEmpty
            ? "User"
            : fullName

        emailLabel.text =
            profile.email

        print(
            "🖼️ Avatar URL:",
            profile.avatarURL ?? "nil"
        )

        loadAvatar(
            from: profile.avatarURL
        )
    }

    // MARK: - Load Avatar

    private func loadAvatar(
        from urlString: String?
    ) {

        guard
            let urlString,
            !urlString.isEmpty,
            let url = URL(string: urlString)
        else {

            print("⚠️ Avatar URL is empty")

            setDefaultAvatar()

            return
        }


        Task {

            do {

                let (
                    data,
                    response
                ) = try await URLSession.shared.data(
                    from: url
                )

                guard
                    let httpResponse =
                        response as? HTTPURLResponse
                else {

                    await MainActor.run {
                        self.setDefaultAvatar()
                    }

                    return
                }


                guard
                    httpResponse.statusCode == 200,
                    let image = UIImage(data: data)
                else {

                    print("❌ Failed to create avatar image")

                    await MainActor.run {
                        self.setDefaultAvatar()
                    }

                    return
                }

                await MainActor.run {

                    self.avatarImageView.image = image

                }

            } catch {

                print(
                    "❌ Avatar loading failed:",
                    error
                )

                await MainActor.run {

                    self.setDefaultAvatar()
                }
            }
        }
    }

    // MARK: - Default Avatar

    private func setDefaultAvatar() {

        DispatchQueue.main.async { [weak self] in

            self?.avatarImageView.image =
                UIImage(
                    named:
                        "circle-user-solid"
                )
        }
    }

    // MARK: - Localization

    private func updateLocalization() {

        activityTitleLabel.text =
            Resources.Strings.Profile.myActivity

        settingsTitleLabel.text =
            Resources.Strings.Profile.settings

        otherTitleLabel.text =
            Resources.Strings.Profile.other

        reviewsRow.setTitle(
            Resources.Strings.Profile.myReviews
        )

        restaurantsRow.setTitle(
            Resources.Strings.Profile.myRestaurants
        )

        savedRow.setTitle(
            Resources.Strings.Profile.saved
        )

        languageRow.setTitle(
            Resources.Strings.Profile.language
        )

        notificationsRow.setTitle(
            Resources.Strings.Profile.notifications
        )

        aboutRow.setTitle(
            Resources.Strings.Profile.about
        )

        logoutRow.setTitle(
            Resources.Strings.Profile.logout
        )

        languageRow.setRightText(
            LocalizationManager.shared
                .currentLanguage
                .displayName
        )
    }

    @objc
    private func languageDidChange() {

        DispatchQueue.main.async { [weak self] in

            self?.updateLocalization()
        }
    }

    // MARK: - Add Views

    override func addViews() {

        view.addSubview(
            scrollView
        )

        scrollView.addSubview(
            contentView
        )

        // Profile

        contentView.addSubview(
            avatarImageView
        )

        contentView.addSubview(
            editButton
        )

        contentView.addSubview(
            nameLabel
        )

        contentView.addSubview(
            emailLabel
        )

        // Activity

        contentView.addSubview(
            activityTitleLabel
        )

        contentView.addSubview(
            activityContainer
        )

        activityContainer.addSubview(
            reviewsRow
        )

        activityContainer.addSubview(
            restaurantsRow
        )

        activityContainer.addSubview(
            savedRow
        )

        // Settings

        contentView.addSubview(
            settingsTitleLabel
        )

        contentView.addSubview(
            settingsContainer
        )

        settingsContainer.addSubview(
            languageRow
        )

        settingsContainer.addSubview(
            notificationsRow
        )

        // Other

        contentView.addSubview(
            otherTitleLabel
        )

        contentView.addSubview(
            otherContainer
        )

        otherContainer.addSubview(
            aboutRow
        )

        otherContainer.addSubview(
            logoutRow
        )

        // MARK: - Actions

        editButton.addTarget(
            self,
            action: #selector(
                editButtonTapped
            ),
            for: UIControl.Event.touchUpInside
        )

        reviewsRow.addTarget(
            self,
            action: #selector(
                reviewsTapped
            ),
            for: UIControl.Event.touchUpInside
        )

        restaurantsRow.addTarget(
            self,
            action: #selector(
                restaurantsTapped
            ),
            for: UIControl.Event.touchUpInside
        )

        savedRow.addTarget(
            self,
            action: #selector(
                savedTapped
            ),
            for: UIControl.Event.touchUpInside
        )

        languageRow.addTarget(
            self,
            action: #selector(
                languageTapped
            ),
            for: UIControl.Event.touchUpInside
        )

        notificationsRow.addTarget(
            self,
            action: #selector(
                notificationsTapped
            ),
            for: UIControl.Event.touchUpInside
        )

        aboutRow.addTarget(
            self,
            action: #selector(
                aboutTapped
            ),
            for: UIControl.Event.touchUpInside
        )

        logoutRow.addTarget(
            self,
            action: #selector(
                logoutTapped
            ),
            for: UIControl.Event.touchUpInside
        )
    }

    // MARK: - Layout

    override func layoutViews() {

        scrollView.translatesAutoresizingMaskIntoConstraints =
            false

        contentView.translatesAutoresizingMaskIntoConstraints =
            false

        avatarImageView.translatesAutoresizingMaskIntoConstraints =
            false

        editButton.translatesAutoresizingMaskIntoConstraints =
            false

        nameLabel.translatesAutoresizingMaskIntoConstraints =
            false

        emailLabel.translatesAutoresizingMaskIntoConstraints =
            false

        activityTitleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        activityContainer.translatesAutoresizingMaskIntoConstraints =
            false

        reviewsRow.translatesAutoresizingMaskIntoConstraints =
            false

        restaurantsRow.translatesAutoresizingMaskIntoConstraints =
            false

        savedRow.translatesAutoresizingMaskIntoConstraints =
            false

        settingsTitleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        settingsContainer.translatesAutoresizingMaskIntoConstraints =
            false

        languageRow.translatesAutoresizingMaskIntoConstraints =
            false

        notificationsRow.translatesAutoresizingMaskIntoConstraints =
            false

        otherTitleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        otherContainer.translatesAutoresizingMaskIntoConstraints =
            false

        aboutRow.translatesAutoresizingMaskIntoConstraints =
            false

        logoutRow.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            // MARK: Scroll View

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

            // MARK: Content View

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

            // MARK: Avatar

            avatarImageView.topAnchor.constraint(
                equalTo:
                    contentView.topAnchor,
                constant: 30
            ),

            avatarImageView.centerXAnchor.constraint(
                equalTo:
                    contentView.centerXAnchor
            ),

            avatarImageView.widthAnchor.constraint(
                equalToConstant: 112
            ),

            avatarImageView.heightAnchor.constraint(
                equalToConstant: 112
            ),

            // MARK: Edit Button

            editButton.trailingAnchor.constraint(
                equalTo:
                    avatarImageView.trailingAnchor,
                constant: 4
            ),

            editButton.bottomAnchor.constraint(
                equalTo:
                    avatarImageView.bottomAnchor,
                constant: 4
            ),

            editButton.widthAnchor.constraint(
                equalToConstant: 36
            ),

            editButton.heightAnchor.constraint(
                equalToConstant: 36
            ),

            // MARK: Name

            nameLabel.topAnchor.constraint(
                equalTo:
                    avatarImageView.bottomAnchor,
                constant: 16
            ),

            nameLabel.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            nameLabel.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            nameLabel.heightAnchor.constraint(
                equalToConstant: 32
            ),

            // MARK: Email

            emailLabel.topAnchor.constraint(
                equalTo:
                    nameLabel.bottomAnchor,
                constant: 2
            ),

            emailLabel.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            emailLabel.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            emailLabel.heightAnchor.constraint(
                equalToConstant: 20
            ),

            // MARK: Activity Title

            activityTitleLabel.topAnchor.constraint(
                equalTo:
                    emailLabel.bottomAnchor,
                constant: 36
            ),

            activityTitleLabel.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 50
            ),

            activityTitleLabel.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -50
            ),

            activityTitleLabel.heightAnchor.constraint(
                equalToConstant: 18
            ),

            // MARK: Activity Container

            activityContainer.topAnchor.constraint(
                equalTo:
                    activityTitleLabel.bottomAnchor,
                constant: 8
            ),

            activityContainer.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            activityContainer.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            activityContainer.heightAnchor.constraint(
                equalToConstant: 177
            ),

            // MARK: Reviews Row

            reviewsRow.topAnchor.constraint(
                equalTo:
                    activityContainer.topAnchor
            ),

            reviewsRow.leadingAnchor.constraint(
                equalTo:
                    activityContainer.leadingAnchor
            ),

            reviewsRow.trailingAnchor.constraint(
                equalTo:
                    activityContainer.trailingAnchor
            ),

            reviewsRow.heightAnchor.constraint(
                equalToConstant: 59
            ),

            // MARK: Restaurants Row

            restaurantsRow.topAnchor.constraint(
                equalTo:
                    reviewsRow.bottomAnchor
            ),

            restaurantsRow.leadingAnchor.constraint(
                equalTo:
                    activityContainer.leadingAnchor
            ),

            restaurantsRow.trailingAnchor.constraint(
                equalTo:
                    activityContainer.trailingAnchor
            ),

            restaurantsRow.heightAnchor.constraint(
                equalToConstant: 59
            ),

            // MARK: Saved Row

            savedRow.topAnchor.constraint(
                equalTo:
                    restaurantsRow.bottomAnchor
            ),

            savedRow.leadingAnchor.constraint(
                equalTo:
                    activityContainer.leadingAnchor
            ),

            savedRow.trailingAnchor.constraint(
                equalTo:
                    activityContainer.trailingAnchor
            ),

            savedRow.heightAnchor.constraint(
                equalToConstant: 59
            ),

            // MARK: Settings Title

            settingsTitleLabel.topAnchor.constraint(
                equalTo:
                    activityContainer.bottomAnchor,
                constant: 22
            ),

            settingsTitleLabel.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 50
            ),

            settingsTitleLabel.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -50
            ),

            settingsTitleLabel.heightAnchor.constraint(
                equalToConstant: 18
            ),

            // MARK: Settings Container

            settingsContainer.topAnchor.constraint(
                equalTo:
                    settingsTitleLabel.bottomAnchor,
                constant: 8
            ),

            settingsContainer.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            settingsContainer.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            settingsContainer.heightAnchor.constraint(
                equalToConstant: 118
            ),

            // MARK: Language Row

            languageRow.topAnchor.constraint(
                equalTo:
                    settingsContainer.topAnchor
            ),

            languageRow.leadingAnchor.constraint(
                equalTo:
                    settingsContainer.leadingAnchor
            ),

            languageRow.trailingAnchor.constraint(
                equalTo:
                    settingsContainer.trailingAnchor
            ),

            languageRow.heightAnchor.constraint(
                equalToConstant: 59
            ),

            // MARK: Notifications Row

            notificationsRow.topAnchor.constraint(
                equalTo:
                    languageRow.bottomAnchor
            ),

            notificationsRow.leadingAnchor.constraint(
                equalTo:
                    settingsContainer.leadingAnchor
            ),

            notificationsRow.trailingAnchor.constraint(
                equalTo:
                    settingsContainer.trailingAnchor
            ),

            notificationsRow.heightAnchor.constraint(
                equalToConstant: 59
            ),

            // MARK: Other Title

            otherTitleLabel.topAnchor.constraint(
                equalTo:
                    settingsContainer.bottomAnchor,
                constant: 22
            ),

            otherTitleLabel.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 50
            ),

            otherTitleLabel.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -50
            ),

            otherTitleLabel.heightAnchor.constraint(
                equalToConstant: 18
            ),

            // MARK: Other Container

            otherContainer.topAnchor.constraint(
                equalTo:
                    otherTitleLabel.bottomAnchor,
                constant: 8
            ),

            otherContainer.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            otherContainer.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            otherContainer.heightAnchor.constraint(
                equalToConstant: 118
            ),

            // MARK: About Row

            aboutRow.topAnchor.constraint(
                equalTo:
                    otherContainer.topAnchor
            ),

            aboutRow.leadingAnchor.constraint(
                equalTo:
                    otherContainer.leadingAnchor
            ),

            aboutRow.trailingAnchor.constraint(
                equalTo:
                    otherContainer.trailingAnchor
            ),

            aboutRow.heightAnchor.constraint(
                equalToConstant: 59
            ),

            // MARK: Logout Row

            logoutRow.topAnchor.constraint(
                equalTo:
                    aboutRow.bottomAnchor
            ),

            logoutRow.leadingAnchor.constraint(
                equalTo:
                    otherContainer.leadingAnchor
            ),

            logoutRow.trailingAnchor.constraint(
                equalTo:
                    otherContainer.trailingAnchor
            ),

            logoutRow.heightAnchor.constraint(
                equalToConstant: 59
            ),

            // MARK: Bottom

            otherContainer.bottomAnchor.constraint(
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

// MARK: - Row Factory

private extension ProfileController {

    func createRow(
        icon: String,
        title: String,
        rightText: String? = nil
    ) -> ProfileRowButton {

        let row = ProfileRowButton()

        row.configure(
            icon: icon,
            title: title,
            rightText: rightText
        )

        return row
    }
}

// MARK: - Actions

private extension ProfileController {

    @objc
    func editButtonTapped() {

        let controller =
            EditProfileController()

        controller.hidesBottomBarWhenPushed =
            true

        navigationController?.pushViewController(
            controller,
            animated: true
        )
    }

    @objc
    func reviewsTapped() {

        print(
            "📝 My Reviews tapped"
        )
    }

    @objc
    func restaurantsTapped() {

        let controller =
            MyRestaurantController()

        navigationController?.pushViewController(
            controller,
            animated: true
        )
    }

    @objc
    func savedTapped() {

    }

    @objc
    func languageTapped() {

        let controller =
            LanguageController()

        controller.modalPresentationStyle =
            .pageSheet

        if let sheet =
            controller.sheetPresentationController {

            sheet.detents = [
                .large()
            ]

            sheet.prefersGrabberVisible = false
            sheet.preferredCornerRadius = 28
        }

        present(
            controller,
            animated: true
        )
    }

    @objc
    func notificationsTapped() {

        print(
            "🔔 Notifications tapped"
        )
    }

    @objc
    func aboutTapped() {

    }

    @objc
    func logoutTapped() {

        let alert =
            UIAlertController(
                title: "Logout",
                message:
                    "Are you sure you want to logout?",
                preferredStyle: .alert
            )

        alert.addAction(
            UIAlertAction(
                title: "Cancel",
                style: .cancel
            )
        )

        alert.addAction(
            UIAlertAction(
                title: "Logout",
                style: .destructive
            ) { [weak self] _ in

                self?.performLogout()
            }
        )

        present(
            alert,
            animated: true
        )
    }

    private func performLogout() {

        SessionManager.shared.logout()


        guard
            let window = view.window
        else {
            return
        }

        let loginController =
            LoginController()

        UIView.transition(
            with: window,
            duration: 0.3,
            options: .transitionCrossDissolve,
            animations: {

                window.rootViewController =
                    loginController
            },
            completion: nil
        )
    }
}

// MARK: - Profile Row Button

final class ProfileRowButton: UIControl {

    // MARK: - UI

    private let iconContainer =
        UIView()

    private let iconImageView =
        UIImageView()

    private let titleLabel =
        UILabel()

    private let rightLabel =
        UILabel()

    private let chevronImageView =
        UIImageView()

    private let separatorView =
        UIView()

    // MARK: - Init

    override init(
        frame: CGRect
    ) {

        super.init(
            frame: frame
        )

        addViews()
        layoutViews()
        configure()
    }

    required init?(
        coder: NSCoder
    ) {

        fatalError(
            "init(coder:) has not been implemented"
        )
    }

    // MARK: - Add Views

    private func addViews() {

        addSubview(
            iconContainer
        )

        iconContainer.addSubview(
            iconImageView
        )

        addSubview(
            titleLabel
        )

        addSubview(
            rightLabel
        )

        addSubview(
            chevronImageView
        )

        addSubview(
            separatorView
        )
    }

    // MARK: - Layout

    private func layoutViews() {

        iconContainer.translatesAutoresizingMaskIntoConstraints =
            false

        iconImageView.translatesAutoresizingMaskIntoConstraints =
            false

        titleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        rightLabel.translatesAutoresizingMaskIntoConstraints =
            false

        chevronImageView.translatesAutoresizingMaskIntoConstraints =
            false

        separatorView.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            // Icon container

            iconContainer.leadingAnchor.constraint(
                equalTo:
                    leadingAnchor,
                constant: 14
            ),

            iconContainer.centerYAnchor.constraint(
                equalTo:
                    centerYAnchor
            ),

            iconContainer.widthAnchor.constraint(
                equalToConstant: 30
            ),

            iconContainer.heightAnchor.constraint(
                equalToConstant: 30
            ),

            // Icon

            iconImageView.centerXAnchor.constraint(
                equalTo:
                    iconContainer.centerXAnchor
            ),

            iconImageView.centerYAnchor.constraint(
                equalTo:
                    iconContainer.centerYAnchor
            ),

            iconImageView.widthAnchor.constraint(
                equalToConstant: 16
            ),

            iconImageView.heightAnchor.constraint(
                equalToConstant: 16
            ),

            // Title

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    iconContainer.trailingAnchor,
                constant: 14
            ),

            titleLabel.centerYAnchor.constraint(
                equalTo:
                    centerYAnchor
            ),

            // Right text

            rightLabel.trailingAnchor.constraint(
                equalTo:
                    chevronImageView.leadingAnchor,
                constant: -12
            ),

            rightLabel.centerYAnchor.constraint(
                equalTo:
                    centerYAnchor
            ),

            // Chevron

            chevronImageView.trailingAnchor.constraint(
                equalTo:
                    trailingAnchor,
                constant: -18
            ),

            chevronImageView.centerYAnchor.constraint(
                equalTo:
                    centerYAnchor
            ),

            chevronImageView.widthAnchor.constraint(
                equalToConstant: 8
            ),

            chevronImageView.heightAnchor.constraint(
                equalToConstant: 14
            ),

            // Separator

            separatorView.leadingAnchor.constraint(
                equalTo:
                    titleLabel.leadingAnchor
            ),

            separatorView.trailingAnchor.constraint(
                equalTo:
                    trailingAnchor,
                constant: -14
            ),

            separatorView.bottomAnchor.constraint(
                equalTo:
                    bottomAnchor
            ),

            separatorView.heightAnchor.constraint(
                equalToConstant: 1
            )
        ])

        titleLabel.setContentHuggingPriority(
            .defaultLow,
            for: .horizontal
        )

        rightLabel.setContentHuggingPriority(
            .required,
            for: .horizontal
        )
    }

    // MARK: - Configure

    private func configure() {

        backgroundColor = .clear

        titleLabel.font =
            Resources.Fonts.Manrope.regular(
                size: 16
            )

        titleLabel.textColor =
            UIColor(named: "on-surface")

        rightLabel.font =
            Resources.Fonts.Manrope.regular(
                size: 14
            )

        rightLabel.textColor =
            UIColor(named: "on-surface-variant")

        chevronImageView.image =
            UIImage(
                systemName:
                    "chevron.right"
            )

        chevronImageView.tintColor =
            UIColor(named: "on-surface-variant")

        chevronImageView.contentMode =
            .scaleAspectFit

        separatorView.backgroundColor =
            UIColor(named: "inActive")
    }

    // MARK: - Configure Row

    func configure(
        icon: String,
        title: String,
        rightText: String? = nil
    ) {

        iconImageView.image =
            UIImage(
                systemName: icon
            )

        iconImageView.tintColor =
            UIColor(named: "on-surface-variant")

        iconContainer.backgroundColor =
            UIColor(named: "inActive")

        iconContainer.layer.cornerRadius =
            15

        titleLabel.text =
            title

        rightLabel.text =
            rightText

        rightLabel.isHidden =
            rightText == nil
    }

    // MARK: - Update Title

    func setTitle(
        _ title: String
    ) {

        titleLabel.text =
            title
    }

    // MARK: - Update Right Text

    func setRightText(
        _ text: String
    ) {

        rightLabel.text =
            text

        rightLabel.isHidden = false
    }

    // MARK: - Highlight

    override var isHighlighted: Bool {

        didSet {

            UIView.animate(
                withDuration: 0.12
            ) {

                self.alpha =
                    self.isHighlighted
                    ? 0.55
                    : 1.0
            }
        }
    }
}
