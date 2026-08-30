//
//  HomeHeaderView.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 16/08/26.
//

import UIKit

final class HomeHeaderView: UIView {

    // MARK: - Services

    private let networkService = NetworkService()

    // MARK: - UI

    private let avatarImageView = UIImageView()

    private let greetingLabel = UILabel()
    private let nameLabel = UILabel()

    private let notificationButton =
        UIButton(type: .system)

    private let textStackView = UIStackView()

    // MARK: - Init

    override init(frame: CGRect) {

        super.init(frame: frame)

        addViews()
        layoutViews()
        configure()
        loadUserData()
        fetchProfile()
    }

    required init?(coder: NSCoder) {

        fatalError(
            "init(coder:) has not been implemented"
        )
    }

    // MARK: - Add Views

    private func addViews() {

        addSubview(avatarImageView)
        addSubview(textStackView)
        addSubview(notificationButton)

        textStackView.addArrangedSubview(
            greetingLabel
        )

        textStackView.addArrangedSubview(
            nameLabel
        )
    }

    // MARK: - Layout

    private func layoutViews() {

        avatarImageView.translatesAutoresizingMaskIntoConstraints =
            false

        textStackView.translatesAutoresizingMaskIntoConstraints =
            false

        notificationButton.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            // MARK: Avatar

            avatarImageView.leadingAnchor.constraint(
                equalTo: leadingAnchor
            ),

            avatarImageView.centerYAnchor.constraint(
                equalTo: centerYAnchor
            ),

            avatarImageView.widthAnchor.constraint(
                equalToConstant: 50
            ),

            avatarImageView.heightAnchor.constraint(
                equalToConstant: 50
            ),

            // MARK: Text

            textStackView.leadingAnchor.constraint(
                equalTo:
                    avatarImageView.trailingAnchor,
                constant: 12
            ),

            textStackView.centerYAnchor.constraint(
                equalTo: centerYAnchor
            ),

            textStackView.trailingAnchor.constraint(
                lessThanOrEqualTo:
                    notificationButton.leadingAnchor,
                constant: -12
            ),

            // MARK: Notification

            notificationButton.trailingAnchor.constraint(
                equalTo: trailingAnchor
            ),

            notificationButton.centerYAnchor.constraint(
                equalTo: centerYAnchor
            ),

            notificationButton.widthAnchor.constraint(
                equalToConstant: 40
            ),

            notificationButton.heightAnchor.constraint(
                equalToConstant: 40
            )
        ])
    }

    // MARK: - Configure

    private func configure() {

        // MARK: Avatar

        avatarImageView.backgroundColor =
            UIColor(
                named: "surface-container-highest"
            )

        avatarImageView.layer.cornerRadius = 25

        avatarImageView.clipsToBounds = true

        avatarImageView.image =
            UIImage(
                named: "user"
            )?.withRenderingMode(
                .alwaysTemplate
            )

        avatarImageView.tintColor =
            UIColor(
                named: "on-surface-variant"
            )

        avatarImageView.contentMode =
            .scaleAspectFill

        // MARK: Text Stack

        textStackView.axis = .vertical

        textStackView.spacing = 0

        // MARK: Greeting

        greetingLabel.text =
            greetingText()

        greetingLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 11
            )

        greetingLabel.textColor =
            UIColor(
                named: "on-surface-variant"
            )

        // MARK: Name

        nameLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 22
            )

        nameLabel.textColor =
            UIColor(
                named: "primary"
            )

        // MARK: Notification

        notificationButton.setImage(
            UIImage(
                systemName: "bell"
            ),
            for: .normal
        )

        notificationButton.tintColor =
            UIColor(
                named: "primary"
            )

        notificationButton.backgroundColor =
            UIColor(
                named: "surface-container"
            )

        notificationButton.layer.cornerRadius = 20
    }

    // MARK: - Greeting

    private func greetingText() -> String {

        let hour =
            Calendar.current.component(
                .hour,
                from: Date()
            )

        switch hour {

        case 5..<12:

            return Resources.Strings.Home.goodMorning

        case 12..<18:

            return Resources.Strings.Home.goodAfternoon

        default:

            return Resources.Strings.Home.goodEvening
        }
    }

    // MARK: - User Data

    private func loadUserData() {

        nameLabel.text =
            SessionManager.shared.name
            ?? SessionManager.shared.username
            ?? "User"
    }

    // MARK: - Fetch Profile

    private func fetchProfile() {

        Task {

            do {

                let profile =
                    try await networkService.fetchProfile()

                await MainActor.run {

                    self.nameLabel.text =
                        self.fullName(
                            firstName: profile.firstName,
                            lastName: profile.lastName
                        )

                    self.loadAvatar(
                        from: profile.avatarURL
                    )
                }

            } catch {

                print(
                    "❌ Home profile failed:",
                    error
                )
            }
        }
    }

    // MARK: - Full Name

    private func fullName(
        firstName: String,
        lastName: String
    ) -> String {

        let name =
            "\(firstName) \(lastName)"
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                )

        return name.isEmpty
            ? (
                SessionManager.shared.name
                ?? SessionManager.shared.username
                ?? "User"
            )
            : name
    }

    // MARK: - Avatar

    private func loadAvatar(
        from urlString: String?
    ) {

        guard
            let urlString,
            !urlString.isEmpty,
            let url = URL(
                string: urlString
            )
        else {

            setDefaultAvatar()

            return
        }

       

        Task {

            do {

                let (
                    data,
                    response
                ) =
                    try await URLSession.shared.data(
                        from: url
                    )

                guard
                    let httpResponse =
                        response as? HTTPURLResponse,
                    httpResponse.statusCode == 200,
                    let image =
                        UIImage(data: data)
                else {

                    await MainActor.run {

                        self.setDefaultAvatar()
                    }

                    return
                }

                await MainActor.run {

                    self.avatarImageView.image =
                        image

                    self.avatarImageView.tintColor =
                        nil

                   
                }

            } catch {

                print(
                    "❌ Home avatar loading failed:",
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

        avatarImageView.image =
            UIImage(
                named: "user"
            )?.withRenderingMode(
                .alwaysTemplate
            )

        avatarImageView.tintColor =
            UIColor(
                named: "on-surface-variant"
            )
    }
}
