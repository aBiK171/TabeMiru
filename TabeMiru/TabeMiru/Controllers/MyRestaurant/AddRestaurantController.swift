//
//  AddRestaurantController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 18/08/26.
//

import UIKit
import PhotosUI

final class AddRestaurantController: BaseController {

    // MARK: - Properties

    private let networkService = NetworkService()

    private let restaurant: Restaurant?

    private var selectedImage: UIImage?

    private var selectedLatitude: Double = 0

    private var selectedLongitude: Double = 0

    private var selectedCategory: RestaurantCategory?

    private var isCategoryDropdownVisible = false

    // MARK: - Views

    private let scrollView =
        UIScrollView()

    private let contentView =
        UIView()

    private let headerView =
        UIView()

    private let backButton =
        UIButton(type: .system)

    private let titleLabel =
        UILabel()

    private let formStackView =
        UIStackView()

    // MARK: - Image

    private let imageTitleLabel =
        UILabel()

    private let imageButton =
        UIButton(type: .system)

    private let imageView =
        UIImageView()

    private let imageIconView =
        UIImageView()

    private let imageHintLabel =
        UILabel()

    // MARK: - Fields

    private let nameField =
        UITextField()

    private let categoryField =
        UITextField()

    private let categoryDropdownTableView =
        UITableView(
            frame: .zero,
            style: .plain
        )

    private let addressField =
        UITextField()

    private let phoneField =
        UITextField()

    private let websiteField =
        UITextField()

    private let openingTimeField =
        UITextField()

    private let closingTimeField =
        UITextField()

    private let descriptionTextView =
        UITextView()

    // MARK: - Location

    private let locationTitleLabel =
        UILabel()

    private let locationContainerView =
        UIView()

    private let locationButton =
        UIButton(type: .system)

    private let locationIconView =
        UIImageView()

    private let locationLabel =
        UILabel()

    // MARK: - Save

    private let saveButton =
        UIButton(type: .system)

    private let activityIndicator =
        UIActivityIndicatorView(
            style: .medium
        )

    // MARK: - Init

    init(
        restaurant: Restaurant? = nil
    ) {

        self.restaurant = restaurant

        super.init(
            nibName: nil,
            bundle: nil
        )
    }

    required init?(
        coder: NSCoder
    ) {

        fatalError(
            "init(coder:) has not been implemented"
        )
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {

        super.viewDidLoad()

        setupActions()

        setupCategoryDropdown()

        if let restaurant {

            configureForEdit(
                restaurant
            )
        }
        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )

        tapGesture.cancelsTouchesInView = false

        view.addGestureRecognizer(tapGesture)
    }
    // MARK: - Keyboard

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    override func viewWillAppear(
        _ animated: Bool
    ) {

        super.viewWillAppear(animated)

        navigationController?.setNavigationBarHidden(
            true,
            animated: false
        )

        tabBarController?.isTabBarHidden = true
    }

    override func viewWillDisappear(
        _ animated: Bool
    ) {

        super.viewWillDisappear(animated)

        navigationController?.setNavigationBarHidden(
            false,
            animated: false
        )

        tabBarController?.isTabBarHidden = false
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
            titleLabel
        )

        view.addSubview(
            scrollView
        )

        scrollView.addSubview(
            contentView
        )

        contentView.addSubview(
            formStackView
        )

        contentView.addSubview(
            categoryDropdownTableView
        )

        contentView.addSubview(
            saveButton
        )

        contentView.addSubview(
            activityIndicator
        )

        formStackView.addArrangedSubview(
            makeImageContainer()
        )

        formStackView.addArrangedSubview(
            makeFieldContainer(
                title:
                    Resources.Strings.AddRestaurant.restaurantName,
                field:
                    nameField
            )
        )

        formStackView.addArrangedSubview(
            makeCategoryContainer()
        )

        formStackView.addArrangedSubview(
            makeFieldContainer(
                title:
                    Resources.Strings.AddRestaurant.address,
                field:
                    addressField
            )
        )

        formStackView.addArrangedSubview(
            makeLocationContainer()
        )

        formStackView.addArrangedSubview(
            makeFieldContainer(
                title:
                    Resources.Strings.AddRestaurant.phone,
                field:
                    phoneField
            )
        )

        formStackView.addArrangedSubview(
            makeFieldContainer(
                title:
                    Resources.Strings.AddRestaurant.website,
                field:
                    websiteField
            )
        )

        formStackView.addArrangedSubview(
            makeFieldContainer(
                title:
                    Resources.Strings.AddRestaurant.openingTime,
                field:
                    openingTimeField
            )
        )

        formStackView.addArrangedSubview(
            makeFieldContainer(
                title:
                    Resources.Strings.AddRestaurant.closingTime,
                field:
                    closingTimeField
            )
        )

        formStackView.addArrangedSubview(
            makeTextViewContainer()
        )
    }

    // MARK: - Layout

    override func layoutViews() {

        headerView.translatesAutoresizingMaskIntoConstraints =
            false

        backButton.translatesAutoresizingMaskIntoConstraints =
            false

        titleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        scrollView.translatesAutoresizingMaskIntoConstraints =
            false

        contentView.translatesAutoresizingMaskIntoConstraints =
            false

        formStackView.translatesAutoresizingMaskIntoConstraints =
            false

        categoryDropdownTableView.translatesAutoresizingMaskIntoConstraints =
            false

        saveButton.translatesAutoresizingMaskIntoConstraints =
            false

        activityIndicator.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            // MARK: Header

            headerView.topAnchor.constraint(
                equalTo:
                    view.safeAreaLayoutGuide.topAnchor
            ),

            headerView.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor
            ),

            headerView.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor
            ),

            headerView.heightAnchor.constraint(
                equalToConstant: 64
            ),

            backButton.leadingAnchor.constraint(
                equalTo:
                    headerView.leadingAnchor,
                constant: 12
            ),

            backButton.centerYAnchor.constraint(
                equalTo:
                    headerView.centerYAnchor
            ),

            backButton.widthAnchor.constraint(
                equalToConstant: 44
            ),

            backButton.heightAnchor.constraint(
                equalToConstant: 44
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    backButton.trailingAnchor,
                constant: 4
            ),

            titleLabel.trailingAnchor.constraint(
                equalTo:
                    headerView.trailingAnchor,
                constant: -20
            ),

            titleLabel.centerYAnchor.constraint(
                equalTo:
                    headerView.centerYAnchor
            ),

            // MARK: Scroll

            scrollView.topAnchor.constraint(
                equalTo:
                    headerView.bottomAnchor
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

            // MARK: Form

            formStackView.topAnchor.constraint(
                equalTo:
                    contentView.topAnchor,
                constant: 20
            ),

            formStackView.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            formStackView.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            // MARK: Category Dropdown

            categoryDropdownTableView.topAnchor.constraint(
                equalTo:
                    categoryField.bottomAnchor,
                constant: 4
            ),

            categoryDropdownTableView.leadingAnchor.constraint(
                equalTo:
                    categoryField.leadingAnchor
            ),

            categoryDropdownTableView.trailingAnchor.constraint(
                equalTo:
                    categoryField.trailingAnchor
            ),

            categoryDropdownTableView.heightAnchor.constraint(
                equalToConstant: 240
            ),

            // MARK: Save

            saveButton.topAnchor.constraint(
                equalTo:
                    formStackView.bottomAnchor,
                constant: 28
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
                constant: -32
            ),

            // MARK: Activity

            activityIndicator.centerXAnchor.constraint(
                equalTo:
                    saveButton.centerXAnchor
            ),

            activityIndicator.centerYAnchor.constraint(
                equalTo:
                    saveButton.centerYAnchor
            )
        ])

        categoryDropdownTableView.isHidden =
            true
    }

    // MARK: - Configure

    override func configure() {

        super.configure()

        view.backgroundColor =
            UIColor(
                named:
                    "surface-container-lowest"
            )

        // MARK: Header

        headerView.backgroundColor =
            UIColor(
                named:
                    "surface"
            )

        backButton.setImage(
            Resources.Images.Common.chevronLeft,
            for: .normal
        )

        backButton.tintColor =
            UIColor(
                named:
                    "primary"
            )

        titleLabel.text =
            restaurant == nil
            ? Resources.Strings.AddRestaurant.addTitle
            : Resources.Strings.AddRestaurant.editTitle

        titleLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 22
            )

        titleLabel.textColor =
            UIColor(
                named:
                    "primary"
            )

        // MARK: Stack

        formStackView.axis =
            .vertical

        formStackView.spacing =
            20

        // MARK: Image

        configureImagePicker()

        // MARK: Fields

        configureTextField(
            nameField,
            placeholder:
                Resources.Strings.AddRestaurant
                .restaurantNamePlaceholder
        )

        configureTextField(
            categoryField,
            placeholder:
                Resources.Strings.AddRestaurant
                .categoryPlaceholder
        )

        configureTextField(
            addressField,
            placeholder:
                Resources.Strings.AddRestaurant
                .addressPlaceholder
        )

        configureTextField(
            phoneField,
            placeholder:
                Resources.Strings.AddRestaurant
                .phonePlaceholder
        )

        configureTextField(
            websiteField,
            placeholder:
                Resources.Strings.AddRestaurant
                .websitePlaceholder
        )

        configureTextField(
            openingTimeField,
            placeholder:
                Resources.Strings.AddRestaurant
                .openingTimePlaceholder
        )

        configureTextField(
            closingTimeField,
            placeholder:
                Resources.Strings.AddRestaurant
                .closingTimePlaceholder
        )

        nameField.autocapitalizationType =
            .none

        addressField.autocapitalizationType =
            .none

        phoneField.keyboardType =
            .phonePad

        websiteField.autocapitalizationType =
            .none

        websiteField.autocorrectionType =
            .no

        websiteField.keyboardType =
            .URL

        openingTimeField.autocapitalizationType =
            .none

        closingTimeField.autocapitalizationType =
            .none

        descriptionTextView.autocapitalizationType =
            .none

        descriptionTextView.autocorrectionType =
            .no

        categoryField.isUserInteractionEnabled =
            true

        categoryField.tintColor =
            .clear

        // MARK: Description

        descriptionTextView.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )

        descriptionTextView.textColor =
            UIColor(
                named:
                    "on-surface"
            )

        descriptionTextView.backgroundColor =
            UIColor(
                named:
                    "surface-container-low"
            )

        descriptionTextView.layer.cornerRadius =
            12

        descriptionTextView.layer.borderWidth =
            1

        descriptionTextView.layer.borderColor =
            UIColor(
                named:
                    "outline-variant"
            )?.cgColor

        descriptionTextView.textContainerInset =
            UIEdgeInsets(
                top: 14,
                left: 14,
                bottom: 14,
                right: 14
            )

        descriptionTextView.heightAnchor.constraint(
            equalToConstant: 130
        ).isActive = true

        // MARK: Location

        configureLocation()

        // MARK: Save

        saveButton.backgroundColor =
            UIColor(
                named:
                    "primary"
            )

        saveButton.layer.cornerRadius =
            14

        saveButton.setTitle(
            restaurant == nil
            ? Resources.Strings.AddRestaurant.save
            : Resources.Strings.AddRestaurant.saveChanges,
            for: .normal
        )

        saveButton.setTitleColor(
            .white,
            for: .normal
        )

        saveButton.titleLabel?.font =
            Resources.Fonts.Inter.semiBold(
                size: 17
            )

        activityIndicator.hidesWhenStopped =
            true
    }

    // MARK: - Category Container

    private func makeCategoryContainer() -> UIView {

        let container =
            UIView()

        let titleLabel =
            UILabel()

        titleLabel.text =
            Resources.Strings.AddRestaurant.category

        titleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 13
            )

        titleLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        container.addSubview(
            titleLabel
        )

        container.addSubview(
            categoryField
        )

        titleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        categoryField.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            titleLabel.topAnchor.constraint(
                equalTo:
                    container.topAnchor
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    container.leadingAnchor
            ),

            titleLabel.trailingAnchor.constraint(
                equalTo:
                    container.trailingAnchor
            ),

            categoryField.topAnchor.constraint(
                equalTo:
                    titleLabel.bottomAnchor,
                constant: 7
            ),

            categoryField.leadingAnchor.constraint(
                equalTo:
                    container.leadingAnchor
            ),

            categoryField.trailingAnchor.constraint(
                equalTo:
                    container.trailingAnchor
            ),

            categoryField.heightAnchor.constraint(
                equalToConstant: 50
            ),

            container.bottomAnchor.constraint(
                equalTo:
                    categoryField.bottomAnchor
            )
        ])

        return container
    }

    // MARK: - Category Dropdown

    private func setupCategoryDropdown() {

        categoryDropdownTableView.dataSource =
            self

        categoryDropdownTableView.delegate =
            self

        categoryDropdownTableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier:
                "CategoryCell"
        )

        categoryDropdownTableView.backgroundColor =
            UIColor(
                named:
                    "whiteColor"
            )

        categoryDropdownTableView.layer.cornerRadius =
            12

        categoryDropdownTableView.layer.borderWidth =
            1

        categoryDropdownTableView.layer.borderColor =
            UIColor(
                named:
                    "secondary"
            )?.cgColor

        categoryDropdownTableView.separatorInset =
            UIEdgeInsets(
                top: 0,
                left: 14,
                bottom: 0,
                right: 14
            )

        categoryDropdownTableView.rowHeight =
            48

        categoryDropdownTableView.showsVerticalScrollIndicator =
            true

        categoryDropdownTableView.isHidden =
            true

        let tapGesture =
            UITapGestureRecognizer(
                target:
                    self,
                action:
                    #selector(
                        categoryFieldTapped
                    )
            )

        categoryField.addGestureRecognizer(
            tapGesture
        )

        // MARK: Chevron

        let chevron =
            UIImageView(
                image:
                    UIImage(
                        systemName:
                            "chevron.down"
                    )
            )

        chevron.tintColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        chevron.contentMode =
            .scaleAspectFit

        let chevronContainer =
            UIView(
                frame:
                    CGRect(
                        x: 0,
                        y: 0,
                        width: 42,
                        height: 50
                    )
            )

        chevronContainer.addSubview(
            chevron
        )

        chevron.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            chevron.centerXAnchor.constraint(
                equalTo:
                    chevronContainer.centerXAnchor
            ),

            chevron.centerYAnchor.constraint(
                equalTo:
                    chevronContainer.centerYAnchor
            ),

            chevron.widthAnchor.constraint(
                equalToConstant: 18
            ),

            chevron.heightAnchor.constraint(
                equalToConstant: 18
            )
        ])

        categoryField.rightView =
            chevronContainer

        categoryField.rightViewMode =
            .always
    }

    @objc
    private func categoryFieldTapped() {

        view.endEditing(true)

        toggleCategoryDropdown()
    }

    private func toggleCategoryDropdown() {

        isCategoryDropdownVisible.toggle()

        categoryDropdownTableView.isHidden =
            !isCategoryDropdownVisible

        if isCategoryDropdownVisible {

            categoryDropdownTableView.reloadData()

            contentView.bringSubviewToFront(
                categoryDropdownTableView
            )

            categoryDropdownTableView.alpha =
                0

            UIView.animate(
                withDuration: 0.2
            ) {

                self.categoryDropdownTableView.alpha =
                    1
            }

        } else {

            categoryDropdownTableView.alpha =
                1
        }
    }

    private func hideCategoryDropdown() {

        guard isCategoryDropdownVisible else {
            return
        }

        isCategoryDropdownVisible =
            false

        UIView.animate(
            withDuration: 0.15,
            animations: {

                self.categoryDropdownTableView.alpha =
                    0

            },
            completion: { _ in

                self.categoryDropdownTableView.isHidden =
                    true

                self.categoryDropdownTableView.alpha =
                    1
            }
        )
    }

    // MARK: - Image Container

    private func makeImageContainer() -> UIView {

        let container =
            UIView()

        imageTitleLabel.text =
            Resources.Strings.AddRestaurant.coverImage

        imageTitleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 13
            )

        imageTitleLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        container.addSubview(
            imageTitleLabel
        )

        container.addSubview(
            imageButton
        )

        imageButton.addSubview(
            imageView
        )

        imageButton.addSubview(
            imageIconView
        )

        imageButton.addSubview(
            imageHintLabel
        )

        imageTitleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        imageButton.translatesAutoresizingMaskIntoConstraints =
            false

        imageView.translatesAutoresizingMaskIntoConstraints =
            false

        imageIconView.translatesAutoresizingMaskIntoConstraints =
            false

        imageHintLabel.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            imageTitleLabel.topAnchor.constraint(
                equalTo:
                    container.topAnchor
            ),

            imageTitleLabel.leadingAnchor.constraint(
                equalTo:
                    container.leadingAnchor
            ),

            imageTitleLabel.trailingAnchor.constraint(
                equalTo:
                    container.trailingAnchor
            ),

            imageButton.topAnchor.constraint(
                equalTo:
                    imageTitleLabel.bottomAnchor,
                constant: 7
            ),

            imageButton.leadingAnchor.constraint(
                equalTo:
                    container.leadingAnchor
            ),

            imageButton.trailingAnchor.constraint(
                equalTo:
                    container.trailingAnchor
            ),

            imageButton.heightAnchor.constraint(
                equalToConstant: 190
            ),

            imageButton.bottomAnchor.constraint(
                equalTo:
                    container.bottomAnchor
            ),

            imageView.topAnchor.constraint(
                equalTo:
                    imageButton.topAnchor
            ),

            imageView.leadingAnchor.constraint(
                equalTo:
                    imageButton.leadingAnchor
            ),

            imageView.trailingAnchor.constraint(
                equalTo:
                    imageButton.trailingAnchor
            ),

            imageView.bottomAnchor.constraint(
                equalTo:
                    imageButton.bottomAnchor
            ),

            imageIconView.centerXAnchor.constraint(
                equalTo:
                    imageButton.centerXAnchor
            ),

            imageIconView.centerYAnchor.constraint(
                equalTo:
                    imageButton.centerYAnchor,
                constant: -15
            ),

            imageIconView.widthAnchor.constraint(
                equalToConstant: 42
            ),

            imageIconView.heightAnchor.constraint(
                equalToConstant: 42
            ),

            imageHintLabel.topAnchor.constraint(
                equalTo:
                    imageIconView.bottomAnchor,
                constant: 10
            ),

            imageHintLabel.centerXAnchor.constraint(
                equalTo:
                    imageButton.centerXAnchor
            )
        ])

        return container
    }

    // MARK: - Image Configure

    private func configureImagePicker() {

        imageButton.backgroundColor =
            UIColor(
                named:
                    "surface-container"
            )

        imageButton.layer.cornerRadius =
            12

        imageButton.layer.borderWidth =
            2

        imageButton.layer.borderColor =
            UIColor(
                named:
                    "outline-variant"
            )?.cgColor

        imageButton.clipsToBounds =
            true

        imageView.contentMode =
            .scaleAspectFill

        imageView.clipsToBounds =
            true

        imageView.isHidden =
            true

        imageIconView.image =
            UIImage(
                systemName:
                    "photo.badge.plus"
            )

        imageIconView.tintColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        imageIconView.contentMode =
            .scaleAspectFit

        imageHintLabel.text =
            Resources.Strings.AddRestaurant
            .uploadPhotoHint

        imageHintLabel.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )

        imageHintLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        imageButton.addTarget(
            self,
            action:
                #selector(imageButtonTapped),
            for:
                .touchUpInside
        )
    }

    // MARK: - Location Container

    private func makeLocationContainer() -> UIView {

        let container =
            UIView()

        container.backgroundColor =
            UIColor(
                named:
                    "surface-container-low"
            )

        container.layer.cornerRadius =
            12

        container.layer.borderWidth =
            1

        container.layer.borderColor =
            UIColor(
                named:
                    "outline-variant"
            )?.cgColor

        container.addSubview(
            locationTitleLabel
        )

        container.addSubview(
            locationIconView
        )

        container.addSubview(
            locationLabel
        )

        container.addSubview(
            locationButton
        )

        locationTitleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        locationIconView.translatesAutoresizingMaskIntoConstraints =
            false

        locationLabel.translatesAutoresizingMaskIntoConstraints =
            false

        locationButton.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            locationTitleLabel.topAnchor.constraint(
                equalTo:
                    container.topAnchor,
                constant: 14
            ),

            locationTitleLabel.leadingAnchor.constraint(
                equalTo:
                    container.leadingAnchor,
                constant: 14
            ),

            locationTitleLabel.trailingAnchor.constraint(
                equalTo:
                    container.trailingAnchor,
                constant: -14
            ),

            locationIconView.leadingAnchor.constraint(
                equalTo:
                    container.leadingAnchor,
                constant: 14
            ),

            locationIconView.topAnchor.constraint(
                equalTo:
                    locationTitleLabel.bottomAnchor,
                constant: 12
            ),

            locationIconView.widthAnchor.constraint(
                equalToConstant: 24
            ),

            locationIconView.heightAnchor.constraint(
                equalToConstant: 24
            ),

            locationLabel.leadingAnchor.constraint(
                equalTo:
                    locationIconView.trailingAnchor,
                constant: 10
            ),

            locationLabel.centerYAnchor.constraint(
                equalTo:
                    locationIconView.centerYAnchor
            ),

            locationLabel.trailingAnchor.constraint(
                equalTo:
                    locationButton.leadingAnchor,
                constant: -8
            ),

            locationButton.trailingAnchor.constraint(
                equalTo:
                    container.trailingAnchor,
                constant: -14
            ),

            locationButton.centerYAnchor.constraint(
                equalTo:
                    locationIconView.centerYAnchor
            ),

            locationButton.widthAnchor.constraint(
                equalToConstant: 110
            ),

            locationButton.heightAnchor.constraint(
                equalToConstant: 38
            ),

            locationButton.bottomAnchor.constraint(
                equalTo:
                    container.bottomAnchor,
                constant: -14
            )
        ])

        return container
    }

    // MARK: - Location Configure

    private func configureLocation() {

        locationTitleLabel.text =
            Resources.Strings.AddRestaurant.location

        locationTitleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 13
            )

        locationTitleLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        locationIconView.image =
            UIImage(
                systemName:
                    "mappin.and.ellipse"
            )

        locationIconView.tintColor =
            UIColor(
                named:
                    "primary"
            )

        locationIconView.contentMode =
            .scaleAspectFit

        locationLabel.text =
            Resources.Strings.AddRestaurant
            .locationNotSelected

        locationLabel.font =
            Resources.Fonts.Inter.regular(
                size: 14
            )

        locationLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        locationLabel.numberOfLines =
            2

        locationButton.backgroundColor =
            UIColor(
                named:
                    "primary"
            )

        locationButton.layer.cornerRadius =
            10

        locationButton.setTitle(
            Resources.Strings.AddRestaurant.select,
            for: .normal
        )

        locationButton.setTitleColor(
            .white,
            for: .normal
        )

        locationButton.titleLabel?.font =
            Resources.Fonts.Inter.semiBold(
                size: 14
            )
    }

    // MARK: - Field Container

    private func makeFieldContainer(
        title: String,
        field: UITextField
    ) -> UIView {

        let container =
            UIView()

        let titleLabel =
            UILabel()

        titleLabel.text =
            title

        titleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 13
            )

        titleLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        let stack =
            UIStackView(
                arrangedSubviews: [
                    titleLabel,
                    field
                ]
            )

        stack.axis =
            .vertical

        stack.spacing =
            7

        container.addSubview(
            stack
        )

        stack.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            stack.topAnchor.constraint(
                equalTo:
                    container.topAnchor
            ),

            stack.leadingAnchor.constraint(
                equalTo:
                    container.leadingAnchor
            ),

            stack.trailingAnchor.constraint(
                equalTo:
                    container.trailingAnchor
            ),

            stack.bottomAnchor.constraint(
                equalTo:
                    container.bottomAnchor
            ),

            field.heightAnchor.constraint(
                equalToConstant: 50
            )
        ])

        return container
    }

    // MARK: - Description

    private func makeTextViewContainer() -> UIView {

        let container =
            UIView()

        let titleLabel =
            UILabel()

        titleLabel.text =
            Resources.Strings.AddRestaurant
            .description

        titleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 13
            )

        titleLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        let stack =
            UIStackView(
                arrangedSubviews: [
                    titleLabel,
                    descriptionTextView
                ]
            )

        stack.axis =
            .vertical

        stack.spacing =
            7

        container.addSubview(
            stack
        )

        stack.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            stack.topAnchor.constraint(
                equalTo:
                    container.topAnchor
            ),

            stack.leadingAnchor.constraint(
                equalTo:
                    container.leadingAnchor
            ),

            stack.trailingAnchor.constraint(
                equalTo:
                    container.trailingAnchor
            ),

            stack.bottomAnchor.constraint(
                equalTo:
                    container.bottomAnchor
            )
        ])

        return container
    }

    // MARK: - Text Field

    private func configureTextField(
        _ field: UITextField,
        placeholder: String
    ) {

        field.placeholder =
            placeholder

        field.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )

        field.textColor =
            UIColor(
                named:
                    "on-surface"
            )

        field.backgroundColor =
            UIColor(
                named:
                    "surface-container-low"
            )

        field.layer.cornerRadius =
            12

        field.layer.borderWidth =
            1

        field.layer.borderColor =
            UIColor(
                named:
                    "outline-variant"
            )?.cgColor

        field.leftView =
            UIView(
                frame:
                    CGRect(
                        x: 0,
                        y: 0,
                        width: 14,
                        height: 1
                    )
            )

        field.leftViewMode =
            .always

        field.rightView =
            UIView(
                frame:
                    CGRect(
                        x: 0,
                        y: 0,
                        width: 14,
                        height: 1
                    )
            )

        field.rightViewMode =
            .always

        field.autocorrectionType =
            .no

        field.autocapitalizationType =
            .sentences
    }

    // MARK: - Edit

    private func configureForEdit(
        _ restaurant: Restaurant
    ) {

        nameField.text =
            restaurant.name

        if let category =
            RestaurantCategory.allCases.first(
                where: {
                    $0.rawValue == restaurant.category
                }
            ) {

            selectedCategory =
                category

            categoryField.text =
                category.localizedTitle

        } else {

            categoryField.text =
                restaurant.category
        }

        addressField.text =
            restaurant.address

        phoneField.text =
            restaurant.phone

        websiteField.text =
            restaurant.website

        openingTimeField.text =
            restaurant.openingTime

        closingTimeField.text =
            restaurant.closingTime

        descriptionTextView.text =
            restaurant.description

        selectedLatitude =
            restaurant.latitude

        selectedLongitude =
            restaurant.longitude

        if restaurant.latitude != 0 ||
            restaurant.longitude != 0 {

            locationLabel.text =
                restaurant.address

        } else {

            locationLabel.text =
                Resources.Strings.AddRestaurant
                .locationNotSelected
        }

        if !restaurant.image.isEmpty {

            loadExistingImage(
                from:
                    restaurant.image
            )
        }
    }

    // MARK: - Existing Image

    private func loadExistingImage(
        from string: String
    ) {

        guard let url =
                URL(
                    string:
                        string
                )
        else {
            return
        }

        Task {

            do {

                let (
                    data,
                    _
                ) =
                    try await
                    URLSession.shared.data(
                        from:
                            url
                    )

                guard let image =
                        UIImage(
                            data:
                                data
                        )
                else {
                    return
                }

                await MainActor.run {

                    self.showSelectedImage(
                        image
                    )
                }

            } catch {

                print(
                    "❌ Failed to load restaurant image:",
                    error
                )
            }
        }
    }

    // MARK: - Actions

    private func setupActions() {

        backButton.addTarget(
            self,
            action:
                #selector(backTapped),
            for:
                .touchUpInside
        )

        saveButton.addTarget(
            self,
            action:
                #selector(saveTapped),
            for:
                .touchUpInside
        )

        locationButton.addTarget(
            self,
            action:
                #selector(locationButtonTapped),
            for:
                .touchUpInside
        )

        scrollView.panGestureRecognizer.addTarget(
            self,
            action:
                #selector(scrollViewDidScroll)
        )
    }

    @objc
    private func scrollViewDidScroll() {

        if isCategoryDropdownVisible {

            hideCategoryDropdown()
        }
    }

    @objc
    private func backTapped() {

        navigationController?.popViewController(
            animated:
                true
        )
    }

    @objc
    private func locationButtonTapped() {

        hideCategoryDropdown()

        let controller =
            LocationPickerController(
                initialLatitude:
                    selectedLatitude != 0
                    ? selectedLatitude
                    : nil,

                initialLongitude:
                    selectedLongitude != 0
                    ? selectedLongitude
                    : nil,

                initialAddress:
                    addressField.text
            )

        controller.onLocationSelected =
            { [weak self]
              latitude,
              longitude,
              address in

                guard let self else {
                    return
                }

                self.selectedLatitude =
                    latitude

                self.selectedLongitude =
                    longitude

                self.addressField.text =
                    address

                self.locationLabel.text =
                    address
            }

        navigationController?.pushViewController(
            controller,
            animated:
                true
        )
    }

    @objc
    private func imageButtonTapped() {

        var configuration =
            PHPickerConfiguration(
                photoLibrary:
                    .shared()
            )

        configuration.filter =
            .images

        configuration.selectionLimit =
            1

        configuration.preferredAssetRepresentationMode =
            .current

        let picker =
            PHPickerViewController(
                configuration:
                    configuration
            )

        picker.delegate =
            self

        present(
            picker,
            animated:
                true
        )
    }

    // MARK: - Save

    @objc
    private func saveTapped() {

        view.endEditing(true)

        hideCategoryDropdown()

        let isValid =
            validateFields()


        guard isValid else {

            print(
                "❌ CREATE/UPDATE STOPPED BY VALIDATION"
            )

            return
        }


        if restaurant == nil {

            createRestaurant()

        } else {

            updateRestaurant()
        }
    }

    // MARK: - Image UI

    private func showSelectedImage(
        _ image: UIImage
    ) {

        selectedImage =
            image

        imageView.image =
            image

        imageView.isHidden =
            false

        imageIconView.isHidden =
            true

        imageHintLabel.isHidden =
            true

        imageButton.layer.borderWidth =
            0
    }

    // MARK: - Validation

    private func validateFields() -> Bool {

        if nameField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            )
            .isEmpty == true {

            showAlert(
                title:
                    Resources.Strings.AddRestaurant
                    .missingName,

                message:
                    Resources.Strings.AddRestaurant
                    .missingNameMessage
            )

            return false
        }

        if selectedCategory == nil {

            showAlert(
                title:
                    Resources.Strings.AddRestaurant
                    .missingCategory,

                message:
                    Resources.Strings.AddRestaurant
                    .missingCategoryMessage
            )

            return false
        }

        if addressField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            )
            .isEmpty == true {

            showAlert(
                title:
                    Resources.Strings.AddRestaurant
                    .missingAddress,

                message:
                    Resources.Strings.AddRestaurant
                    .missingAddressMessage
            )

            return false
        }

        if selectedLatitude == 0 &&
            selectedLongitude == 0 {

            showAlert(
                title:
                    Resources.Strings.AddRestaurant
                    .missingLocation,

                message:
                    Resources.Strings.AddRestaurant
                    .missingLocationMessage
            )

            return false
        }

        return true
    }

    // MARK: - Create

    private func createRestaurant() {

        print(
            "🚀 createRestaurant() STARTED"
        )

        setLoading(
            true
        )

        let name =
            nameField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let category =
            selectedCategory?.rawValue ?? ""

        let address =
            addressField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let phone =
            phoneField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let website =
            websiteField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let opening =
            openingTimeField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            )

        let closing =
            closingTimeField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            )

        let description =
            descriptionTextView.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let latitude =
            selectedLatitude

        let longitude =
            selectedLongitude

        Task { [weak self] in

            guard let self else {
                return
            }

            do {

                let restaurant =
                    try await
                    networkService.createRestaurant(

                        name:
                            name,

                        category:
                            category,

                        address:
                            address,

                        latitude:
                            latitude,

                        longitude:
                            longitude,

                        phone:
                            phone,

                        website:
                            website,

                        openingTime:
                            opening?.isEmpty == true
                            ? nil
                            : opening,

                        closingTime:
                            closing?.isEmpty == true
                            ? nil
                            : closing,

                        description:
                            description
                    )


                if let selectedImage {

                 

                    let uploadedRestaurant =
                        try await
                        networkService
                        .uploadRestaurantCoverImage(
                            image:
                                selectedImage
                        )

                    print(
                        "✅ Restaurant image uploaded successfully:",
                        uploadedRestaurant
                    )
                }

                await MainActor.run {

                    self.setLoading(
                        false
                    )

                    print(
                        "✅ CREATE FINISHED SUCCESSFULLY"
                    )

                    self.navigationController?
                        .popViewController(
                            animated:
                                true
                        )
                }

            } catch {

                await MainActor.run {

                    self.setLoading(
                        false
                    )

                    // No alert.
                    // Error is shown only in Xcode console.

                    print(
                        "❌ CREATE RESTAURANT ERROR:",
                        error
                    )

                    if let networkError =
                        error as? NetworkError {

                        print(
                            "❌ NETWORK ERROR:",
                            networkError
                        )
                    }
                }
            }
        }
    }

    // MARK: - Update

    private func updateRestaurant() {

        guard restaurant != nil else {

            return
        }

        setLoading(
            true
        )

        let name =
            nameField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let category =
            selectedCategory?.rawValue
            ?? categoryField.text
            ?? ""

        let address =
            addressField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let phone =
            phoneField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let website =
            websiteField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let opening =
            openingTimeField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            )

        let closing =
            closingTimeField.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            )

        let description =
            descriptionTextView.text?
            .trimmingCharacters(
                in:
                    .whitespacesAndNewlines
            ) ?? ""

        let latitude =
            selectedLatitude

        let longitude =
            selectedLongitude

        Task { [weak self] in

            guard let self else {
                return
            }

            do {

                let restaurant =
                    try await
                    networkService.updateRestaurant(

                        name:
                            name,

                        category:
                            category,

                        address:
                            address,

                        latitude:
                            latitude,

                        longitude:
                            longitude,

                        phone:
                            phone,

                        website:
                            website,

                        openingTime:
                            opening?.isEmpty == true
                            ? nil
                            : opening,

                        closingTime:
                            closing?.isEmpty == true
                            ? nil
                            : closing,

                        description:
                            description
                    )


                if let selectedImage {

                    let uploadedRestaurant =
                        try await
                        networkService
                        .uploadRestaurantCoverImage(
                            image:
                                selectedImage
                        )

                }

                await MainActor.run {

                    self.setLoading(
                        false
                    )

                    print(
                        "✅ UPDATE FINISHED SUCCESSFULLY"
                    )

                    self.navigationController?
                        .popViewController(
                            animated:
                                true
                        )
                }

            } catch {

                await MainActor.run {

                    self.setLoading(
                        false
                    )

                    // No alert.
                    // Error is shown only in Xcode console.


                    if let networkError =
                        error as? NetworkError {

                        print(
                            "❌ NETWORK ERROR:",
                            networkError
                        )
                    }
                }
            }
        }
    }

    // MARK: - Loading

    private func setLoading(
        _ loading: Bool
    ) {

        saveButton.isEnabled =
            !loading

        saveButton.alpha =
            loading
            ? 0.6
            : 1

        if loading {

            activityIndicator
                .startAnimating()

        } else {

            activityIndicator
                .stopAnimating()
        }
    }

    // MARK: - Alert

    private func showAlert(
        title: String,
        message: String
    ) {

        let alert =
            UIAlertController(
                title:
                    title,
                message:
                    message,
                preferredStyle:
                    .alert
            )

        alert.addAction(
            UIAlertAction(
                title:
                    Resources.Strings.Common.ok,
                style:
                    .default
            )
        )

        present(
            alert,
            animated:
                true
        )
    }
}

// MARK: - Category Dropdown
// MARK: UITableViewDataSource

extension AddRestaurantController:
    UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {

        RestaurantCategory.allCases.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell =
            tableView.dequeueReusableCell(
                withIdentifier:
                    "CategoryCell",
                for:
                    indexPath
            )

        let category =
            RestaurantCategory.allCases[
                indexPath.row
            ]

        var content =
            cell.defaultContentConfiguration()

        content.text =
            category.localizedTitle

        content.textProperties.font =
            Resources.Fonts.Inter.regular(
                size:
                    15
            )

        content.textProperties.color =
            UIColor(
                named:
                    "on-surface"
            ) ?? .label

        cell.contentConfiguration =
            content

        cell.backgroundColor =
            .clear

        if category ==
            selectedCategory {

            cell.accessoryType =
                .checkmark

        } else {

            cell.accessoryType =
                .none
        }

        return cell
    }
}

// MARK: - UITableViewDelegate

extension AddRestaurantController:
    UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {

        let category =
            RestaurantCategory.allCases[
                indexPath.row
            ]

        selectedCategory =
            category

        categoryField.text =
            category.localizedTitle

        hideCategoryDropdown()

        tableView.deselectRow(
            at:
                indexPath,
            animated:
                true
        )
    }
}

// MARK: - PHPicker

extension AddRestaurantController:
    PHPickerViewControllerDelegate {

    func picker(
        _ picker: PHPickerViewController,
        didFinishPicking results:
            [PHPickerResult]
    ) {

        picker.dismiss(
            animated:
                true
        )

        guard let result =
                results.first
        else {
            return
        }

        let provider =
            result.itemProvider

        guard provider.canLoadObject(
            ofClass:
                UIImage.self
        )
        else {
            return
        }

        provider.loadObject(
            ofClass:
                UIImage.self
        ) { [weak self]
            object,
            error in

            if let error {

                print(
                    "❌ Image picker error:",
                    error
                )

                return
            }

            guard let image =
                    object as? UIImage
            else {
                return
            }

            DispatchQueue.main.async {

                self?.showSelectedImage(
                    image
                )
            }
        }
    }
}
