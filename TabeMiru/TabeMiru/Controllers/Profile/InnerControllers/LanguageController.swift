//
//  LanguageController.swift
//  TabeMiru
//

import UIKit

final class LanguageController: BaseController {

    // MARK: - Data

    private let languages: [
        (
            flag: String,
            language: LocalizationManager.Language
        )
    ] = [

        (
            flag: "🇬🇧",
            language: .english
        ),

        (
            flag: "🇺🇿",
            language: .uzbek
        ),

        (
            flag: "🇷🇺",
            language: .russian
        ),

        (
            flag: "🇯🇵",
            language: .japanese
        )
    ]

    private var selectedLanguage:
        LocalizationManager.Language {

        LocalizationManager.shared.currentLanguage
    }

    // MARK: - Header

    private let headerView = UIView()

    private let backButton: UIButton = {

        let button = UIButton(
            type: .system
        )

        button.setImage(
            UIImage(
                systemName: "chevron.left"
            ),
            for: .normal
        )

        button.tintColor =
            UIColor(
                named: "on-surface-variant"
            )

        return button
    }()

    private let brandLabel: UILabel = {

        let label = UILabel()

        label.text = "BistroSelect"

        label.font =
            Resources.Fonts.Manrope.semiBold(
                size: 18
            )

        label.textColor =
            UIColor(
                named: "primary"
            )

        label.textAlignment = .center

        return label
    }()

    // MARK: - Title

    private let titleLabel: UILabel = {

        let label = UILabel()

        label.text = "Language"

        label.font =
            Resources.Fonts.Manrope.semiBold(
                size: 42
            )

        label.textColor =
            UIColor(
                named: "on-surface"
            )

        return label
    }()

    private let descriptionLabel: UILabel = {

        let label = UILabel()

        label.text =
            "Select your preferred language for the app interface."

        label.font =
            Resources.Fonts.Manrope.regular(
                size: 18
            )

        label.textColor =
            UIColor(
                named: "on-surface-variant"
            )

        label.numberOfLines = 0

        return label
    }()

    // MARK: - Language Container

    private let languageContainer: UIView = {

        let view = UIView()

        view.backgroundColor = .white

        view.layer.cornerRadius = 18

        view.layer.borderWidth = 1

        view.layer.borderColor =
            UIColor(
                named: "inActive"
            )?.cgColor

        return view
    }()

    private var languageButtons:
        [LanguageRowButton] = []

    // MARK: - Footer

    private let footerLabel: UILabel = {

        let label = UILabel()

        label.text =
            "Language changes apply immediately."

        label.font =
            Resources.Fonts.Manrope.regular(
                size: 14
            )

        label.textColor =
            UIColor(
                named: "on-surface-variant"
            )

        label.textAlignment = .center

        return label
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {

        super.viewDidLoad()
    }

    // MARK: - Add Views

    override func addViews() {

        view.addSubview(
            headerView
        )

        headerView.addSubview(
            backButton
        )

        headerView.addSubview(
            brandLabel
        )

        view.addSubview(
            titleLabel
        )

        view.addSubview(
            descriptionLabel
        )

        view.addSubview(
            languageContainer
        )

        view.addSubview(
            footerLabel
        )

        createLanguageRows()

        backButton.addTarget(
            self,
            action: #selector(
                backButtonTapped
            ),
            for: .touchUpInside
        )
    }

    // MARK: - Create Rows

    private func createLanguageRows() {

        for (index, item)
            in languages.enumerated() {

            let row =
                LanguageRowButton()

            row.configure(
                flag: item.flag,
                title:
                    item.language
                    .localizedDisplayName,
                isSelected:
                    item.language ==
                    selectedLanguage
            )

            row.tag = index

            row.addTarget(
                self,
                action: #selector(
                    languageSelected
                ),
                for: .touchUpInside
            )

            languageContainer.addSubview(
                row
            )

            languageButtons.append(
                row
            )
        }
    }

    // MARK: - Layout

    override func layoutViews() {

        headerView.translatesAutoresizingMaskIntoConstraints =
            false

        backButton.translatesAutoresizingMaskIntoConstraints =
            false

        brandLabel.translatesAutoresizingMaskIntoConstraints =
            false

        titleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        descriptionLabel.translatesAutoresizingMaskIntoConstraints =
            false

        languageContainer.translatesAutoresizingMaskIntoConstraints =
            false

        footerLabel.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            // MARK: Header

            headerView.topAnchor.constraint(
                equalTo:
                    view.safeAreaLayoutGuide.topAnchor,
                constant: 8
            ),

            headerView.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 20
            ),

            headerView.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -20
            ),

            headerView.heightAnchor.constraint(
                equalToConstant: 40
            ),

            // MARK: Back

            backButton.leadingAnchor.constraint(
                equalTo:
                    headerView.leadingAnchor
            ),

            backButton.centerYAnchor.constraint(
                equalTo:
                    headerView.centerYAnchor
            ),

            backButton.widthAnchor.constraint(
                equalToConstant: 32
            ),

            backButton.heightAnchor.constraint(
                equalToConstant: 32
            ),

            // MARK: Brand

            brandLabel.centerXAnchor.constraint(
                equalTo:
                    headerView.centerXAnchor
            ),

            brandLabel.centerYAnchor.constraint(
                equalTo:
                    headerView.centerYAnchor
            ),

            // MARK: Title

            titleLabel.topAnchor.constraint(
                equalTo:
                    headerView.bottomAnchor,
                constant: 45
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 30
            ),

            titleLabel.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -30
            ),

            // MARK: Description

            descriptionLabel.topAnchor.constraint(
                equalTo:
                    titleLabel.bottomAnchor,
                constant: 10
            ),

            descriptionLabel.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 30
            ),

            descriptionLabel.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -30
            ),

            // MARK: Languages

            languageContainer.topAnchor.constraint(
                equalTo:
                    descriptionLabel.bottomAnchor,
                constant: 38
            ),

            languageContainer.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 30
            ),

            languageContainer.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -30
            ),

            languageContainer.heightAnchor.constraint(
                equalToConstant: 408
            ),

            // MARK: Footer

            footerLabel.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 30
            ),

            footerLabel.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -30
            ),

            footerLabel.bottomAnchor.constraint(
                equalTo:
                    view.safeAreaLayoutGuide.bottomAnchor,
                constant: -20
            ),

            footerLabel.heightAnchor.constraint(
                equalToConstant: 20
            )
        ])

        // MARK: Language Rows

        for (index, row)
            in languageButtons.enumerated() {

            row.translatesAutoresizingMaskIntoConstraints =
                false

            NSLayoutConstraint.activate([

                row.leadingAnchor.constraint(
                    equalTo:
                        languageContainer.leadingAnchor
                ),

                row.trailingAnchor.constraint(
                    equalTo:
                        languageContainer.trailingAnchor
                ),

                row.topAnchor.constraint(
                    equalTo:
                        languageContainer.topAnchor,
                    constant:
                        CGFloat(index * 102)
                ),

                row.heightAnchor.constraint(
                    equalToConstant: 102
                )
            ])
        }
    }

    // MARK: - Configure

    override func configure() {

        super.configure()

        view.backgroundColor =
            UIColor(
                named: "background"
            )

        modalPresentationStyle = .pageSheet

        if let sheet =
            sheetPresentationController {

            sheet.detents = [
                .large()
            ]

            sheet.prefersGrabberVisible = false

            sheet.preferredCornerRadius = 28
        }
    }

    // MARK: - Actions

    @objc private func backButtonTapped() {

        dismiss(
            animated: true
        )
    }

    @objc private func languageSelected(
        _ sender: LanguageRowButton
    ) {

        let selected =
            languages[sender.tag].language

        // Save language correctly
        LocalizationManager.shared.setLanguage(
            selected
        )

        // Update checkmarks
        for (index, row)
            in languageButtons.enumerated() {

            row.setSelected(
                index == sender.tag
            )
        }

        // Close sheet
        DispatchQueue.main.asyncAfter(
            deadline: .now() + 0.15
        ) { [weak self] in

            self?.dismiss(
                animated: true
            )
        }
    }
}

// MARK: - Language Row Button

final class LanguageRowButton: UIControl {

    // MARK: - UI

    private let flagLabel = UILabel()

    private let titleLabel = UILabel()

    private let checkImageView =
        UIImageView()

    private let separatorView =
        UIView()

    // MARK: - Init

    override init(frame: CGRect) {

        super.init(frame: frame)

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
            flagLabel
        )

        addSubview(
            titleLabel
        )

        addSubview(
            checkImageView
        )

        addSubview(
            separatorView
        )
    }

    // MARK: - Layout

    private func layoutViews() {

        flagLabel.translatesAutoresizingMaskIntoConstraints =
            false

        titleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        checkImageView.translatesAutoresizingMaskIntoConstraints =
            false

        separatorView.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            // MARK: Flag

            flagLabel.leadingAnchor.constraint(
                equalTo:
                    leadingAnchor,
                constant: 28
            ),

            flagLabel.centerYAnchor.constraint(
                equalTo:
                    centerYAnchor
            ),

            flagLabel.widthAnchor.constraint(
                equalToConstant: 36
            ),

            // MARK: Title

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    flagLabel.trailingAnchor,
                constant: 20
            ),

            titleLabel.centerYAnchor.constraint(
                equalTo:
                    centerYAnchor
            ),

            // MARK: Check

            checkImageView.trailingAnchor.constraint(
                equalTo:
                    trailingAnchor,
                constant: -28
            ),

            checkImageView.centerYAnchor.constraint(
                equalTo:
                    centerYAnchor
            ),

            checkImageView.widthAnchor.constraint(
                equalToConstant: 28
            ),

            checkImageView.heightAnchor.constraint(
                equalToConstant: 28
            ),

            // MARK: Separator

            separatorView.leadingAnchor.constraint(
                equalTo:
                    leadingAnchor,
                constant: 20
            ),

            separatorView.trailingAnchor.constraint(
                equalTo:
                    trailingAnchor,
                constant: -20
            ),

            separatorView.bottomAnchor.constraint(
                equalTo:
                    bottomAnchor
            ),

            separatorView.heightAnchor.constraint(
                equalToConstant: 1
            )
        ])
    }

    // MARK: - Configure

    private func configure() {

        backgroundColor = .clear

        flagLabel.font =
            .systemFont(
                ofSize: 28
            )

        titleLabel.font =
            Resources.Fonts.Manrope.regular(
                size: 20
            )

        titleLabel.textColor =
            UIColor(
                named: "on-surface"
            )

        checkImageView.contentMode =
            .scaleAspectFit

        separatorView.backgroundColor =
            UIColor(
                named: "inActive"
            )
    }

    // MARK: - Configure Row

    func configure(
        flag: String,
        title: String,
        isSelected: Bool
    ) {

        flagLabel.text = flag

        titleLabel.text = title

        setSelected(
            isSelected
        )
    }

    // MARK: - Selection

    func setSelected(
        _ selected: Bool
    ) {

        if selected {

            titleLabel.font =
                Resources.Fonts.Manrope.semiBold(
                    size: 20
                )

            titleLabel.textColor =
                UIColor(
                    named: "primary"
                )

            checkImageView.image =
                UIImage(
                    systemName: "checkmark"
                )

            checkImageView.tintColor =
                UIColor(
                    named: "primary"
                )

        } else {

            titleLabel.font =
                Resources.Fonts.Manrope.regular(
                    size: 20
                )

            titleLabel.textColor =
                UIColor(
                    named: "on-surface"
                )

            checkImageView.image = nil
        }
    }

    // MARK: - Highlight

    override var isHighlighted: Bool {

        didSet {

            UIView.animate(
                withDuration: 0.1
            ) {

                self.alpha =
                    self.isHighlighted
                    ? 0.5
                    : 1.0
            }
        }
    }
}
