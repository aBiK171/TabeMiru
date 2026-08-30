//
//  MyRestaurantController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 18/08/26.
//

import UIKit
import MapKit

final class MyRestaurantController: BaseController {

    // MARK: - Properties

    private let networkService = NetworkService()

    private var restaurant: Restaurant?

    // MARK: - Views

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    // MARK: Header

    private let headerView = UIView()
    private let titleLabel = UILabel()

    private let refreshButton: UIButton = {
        let button = UIButton(type: .system)

        button.setImage(
            UIImage(systemName: "arrow.clockwise"),
            for: .normal
        )

        button.tintColor = UIColor(
            named: "on-surface-variant"
        )

        return button
    }()

    private let deleteButton: UIButton = {
        let button = UIButton(type: .system)

        button.setImage(
            UIImage(systemName: "trash"),
            for: .normal
        )

        button.tintColor = UIColor(
            named: "primary"
        )

        return button
    }()

    // MARK: Empty State

    private let emptyStateView = UIView()
    private let emptyIconView = UIView()
    private let emptyIconImageView = UIImageView()

    private let emptyTitleLabel = UILabel()
    private let emptyDescriptionLabel = UILabel()

    private let addRestaurantButton = UIButton(type: .system)

    // MARK: Restaurant State

    private let restaurantStateView = UIView()

    private let restaurantImageView = UIImageView()
    private let restaurantNameLabel = UILabel()
    private let restaurantCategoryLabel = UILabel()
    private let restaurantAddressLabel = UILabel()

    // MARK: Statistics

    private let statisticsTitleLabel = UILabel()
    private let statisticsStackView = UIStackView()

    private let ratingCard = UIView()
    private let ratingValueLabel = UILabel()
    private let ratingCaptionLabel = UILabel()
    private let ratingIconView = UIImageView()

    private let reviewsCard = UIView()
    private let reviewsValueLabel = UILabel()
    private let reviewsCaptionLabel = UILabel()
    private let reviewsIconView = UIImageView()

    // MARK: Details

    private let detailsTitleLabel = UILabel()
    private let detailsView = UIView()

    private let addressTitleLabel = UILabel()
    private let addressValueLabel = UILabel()

    private let phoneTitleLabel = UILabel()
    private let phoneValueLabel = UILabel()

    private let websiteTitleLabel = UILabel()
    private let websiteValueLabel = UILabel()

    private let hoursTitleLabel = UILabel()
    private let hoursValueLabel = UILabel()

    private let descriptionTitleLabel = UILabel()
    private let descriptionValueLabel = UILabel()

    // MARK: Location

    private let locationTitleLabel = UILabel()
    private let mapView = MKMapView()

    // MARK: Edit

    private let editButton = UIButton(type: .system)

    // MARK: - Lifecycle

    override func viewDidLoad() {

        super.viewDidLoad()

        setupActions()
    }

    override func viewWillAppear(
        _ animated: Bool
    ) {

        super.viewWillAppear(animated)

        navigationController?.setNavigationBarHidden(
            true,
            animated: false
        )

        loadRestaurant()
    }

    override func viewWillDisappear(
        _ animated: Bool
    ) {

        super.viewWillDisappear(animated)

        navigationController?.setNavigationBarHidden(
            false,
            animated: false
        )
    }

    // MARK: - Add Views

    override func addViews() {

        // MARK: Header

        view.addSubview(headerView)

        headerView.addSubview(titleLabel)
        headerView.addSubview(refreshButton)
        headerView.addSubview(deleteButton)

        // MARK: Scroll

        view.addSubview(scrollView)

        scrollView.addSubview(contentView)

        // MARK: Empty State

        contentView.addSubview(emptyStateView)

        emptyStateView.addSubview(emptyIconView)

        emptyIconView.addSubview(
            emptyIconImageView
        )

        emptyStateView.addSubview(
            emptyTitleLabel
        )

        emptyStateView.addSubview(
            emptyDescriptionLabel
        )

        emptyStateView.addSubview(
            addRestaurantButton
        )

        // MARK: Restaurant State

        contentView.addSubview(
            restaurantStateView
        )

        restaurantStateView.addSubview(
            restaurantImageView
        )

        restaurantStateView.addSubview(
            restaurantNameLabel
        )

        restaurantStateView.addSubview(
            restaurantCategoryLabel
        )

        restaurantStateView.addSubview(
            restaurantAddressLabel
        )

        // MARK: Statistics

        restaurantStateView.addSubview(
            statisticsTitleLabel
        )

        restaurantStateView.addSubview(
            statisticsStackView
        )

        statisticsStackView.addArrangedSubview(
            ratingCard
        )

        statisticsStackView.addArrangedSubview(
            reviewsCard
        )

        ratingCard.addSubview(
            ratingIconView
        )

        ratingCard.addSubview(
            ratingValueLabel
        )

        ratingCard.addSubview(
            ratingCaptionLabel
        )

        reviewsCard.addSubview(
            reviewsIconView
        )

        reviewsCard.addSubview(
            reviewsValueLabel
        )

        reviewsCard.addSubview(
            reviewsCaptionLabel
        )

        // MARK: Details

        restaurantStateView.addSubview(
            detailsTitleLabel
        )

        restaurantStateView.addSubview(
            detailsView
        )

        detailsView.addSubview(
            addressTitleLabel
        )

        detailsView.addSubview(
            addressValueLabel
        )

        detailsView.addSubview(
            phoneTitleLabel
        )

        detailsView.addSubview(
            phoneValueLabel
        )

        detailsView.addSubview(
            websiteTitleLabel
        )

        detailsView.addSubview(
            websiteValueLabel
        )

        detailsView.addSubview(
            hoursTitleLabel
        )

        detailsView.addSubview(
            hoursValueLabel
        )

        detailsView.addSubview(
            descriptionTitleLabel
        )

        detailsView.addSubview(
            descriptionValueLabel
        )

        // MARK: Location

        restaurantStateView.addSubview(
            locationTitleLabel
        )

        restaurantStateView.addSubview(
            mapView
        )

        // MARK: Edit

        restaurantStateView.addSubview(
            editButton
        )
    }

    // MARK: - Layout

    override func layoutViews() {

        headerView.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        refreshButton.translatesAutoresizingMaskIntoConstraints = false
        deleteButton.translatesAutoresizingMaskIntoConstraints = false

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        emptyStateView.translatesAutoresizingMaskIntoConstraints = false
        emptyIconView.translatesAutoresizingMaskIntoConstraints = false
        emptyIconImageView.translatesAutoresizingMaskIntoConstraints = false
        emptyTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        emptyDescriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        addRestaurantButton.translatesAutoresizingMaskIntoConstraints = false

        restaurantStateView.translatesAutoresizingMaskIntoConstraints = false

        restaurantImageView.translatesAutoresizingMaskIntoConstraints = false
        restaurantNameLabel.translatesAutoresizingMaskIntoConstraints = false
        restaurantCategoryLabel.translatesAutoresizingMaskIntoConstraints = false
        restaurantAddressLabel.translatesAutoresizingMaskIntoConstraints = false

        statisticsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        statisticsStackView.translatesAutoresizingMaskIntoConstraints = false

        ratingCard.translatesAutoresizingMaskIntoConstraints = false
        ratingIconView.translatesAutoresizingMaskIntoConstraints = false
        ratingValueLabel.translatesAutoresizingMaskIntoConstraints = false
        ratingCaptionLabel.translatesAutoresizingMaskIntoConstraints = false

        reviewsCard.translatesAutoresizingMaskIntoConstraints = false
        reviewsIconView.translatesAutoresizingMaskIntoConstraints = false
        reviewsValueLabel.translatesAutoresizingMaskIntoConstraints = false
        reviewsCaptionLabel.translatesAutoresizingMaskIntoConstraints = false

        detailsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        detailsView.translatesAutoresizingMaskIntoConstraints = false

        addressTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        addressValueLabel.translatesAutoresizingMaskIntoConstraints = false

        phoneTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        phoneValueLabel.translatesAutoresizingMaskIntoConstraints = false

        websiteTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        websiteValueLabel.translatesAutoresizingMaskIntoConstraints = false

        hoursTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        hoursValueLabel.translatesAutoresizingMaskIntoConstraints = false

        descriptionTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionValueLabel.translatesAutoresizingMaskIntoConstraints = false

        locationTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        mapView.translatesAutoresizingMaskIntoConstraints = false

        editButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            // ====================================================
            // HEADER
            // ====================================================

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

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    headerView.leadingAnchor,
                constant: 20
            ),

            titleLabel.centerYAnchor.constraint(
                equalTo:
                    headerView.centerYAnchor
            ),

            // DELETE

            deleteButton.trailingAnchor.constraint(
                equalTo:
                    headerView.trailingAnchor,
                constant: -20
            ),

            deleteButton.centerYAnchor.constraint(
                equalTo:
                    headerView.centerYAnchor
            ),

            deleteButton.widthAnchor.constraint(
                equalToConstant: 40
            ),

            deleteButton.heightAnchor.constraint(
                equalToConstant: 40
            ),

            // REFRESH

            refreshButton.trailingAnchor.constraint(
                equalTo:
                    deleteButton.leadingAnchor,
                constant: -4
            ),

            refreshButton.centerYAnchor.constraint(
                equalTo:
                    headerView.centerYAnchor
            ),

            refreshButton.widthAnchor.constraint(
                equalToConstant: 40
            ),

            refreshButton.heightAnchor.constraint(
                equalToConstant: 40
            ),

            // ====================================================
            // SCROLL VIEW
            // ====================================================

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

            // ====================================================
            // CONTENT
            // ====================================================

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

            // ====================================================
            // EMPTY STATE
            // ====================================================

            emptyStateView.topAnchor.constraint(
                equalTo:
                    contentView.topAnchor,
                constant: 40
            ),

            emptyStateView.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 20
            ),

            emptyStateView.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -20
            ),

            emptyStateView.bottomAnchor.constraint(
                equalTo:
                    contentView.bottomAnchor,
                constant: -40
            ),

            emptyIconView.topAnchor.constraint(
                equalTo:
                    emptyStateView.topAnchor
            ),

            emptyIconView.centerXAnchor.constraint(
                equalTo:
                    emptyStateView.centerXAnchor
            ),

            emptyIconView.widthAnchor.constraint(
                equalToConstant: 88
            ),

            emptyIconView.heightAnchor.constraint(
                equalToConstant: 88
            ),

            emptyIconImageView.centerXAnchor.constraint(
                equalTo:
                    emptyIconView.centerXAnchor
            ),

            emptyIconImageView.centerYAnchor.constraint(
                equalTo:
                    emptyIconView.centerYAnchor
            ),

            emptyIconImageView.widthAnchor.constraint(
                equalToConstant: 42
            ),

            emptyIconImageView.heightAnchor.constraint(
                equalToConstant: 42
            ),

            emptyTitleLabel.topAnchor.constraint(
                equalTo:
                    emptyIconView.bottomAnchor,
                constant: 24
            ),

            emptyTitleLabel.leadingAnchor.constraint(
                equalTo:
                    emptyStateView.leadingAnchor
            ),

            emptyTitleLabel.trailingAnchor.constraint(
                equalTo:
                    emptyStateView.trailingAnchor
            ),

            emptyDescriptionLabel.topAnchor.constraint(
                equalTo:
                    emptyTitleLabel.bottomAnchor,
                constant: 10
            ),

            emptyDescriptionLabel.leadingAnchor.constraint(
                equalTo:
                    emptyStateView.leadingAnchor,
                constant: 20
            ),

            emptyDescriptionLabel.trailingAnchor.constraint(
                equalTo:
                    emptyStateView.trailingAnchor,
                constant: -20
            ),

            addRestaurantButton.topAnchor.constraint(
                equalTo:
                    emptyDescriptionLabel.bottomAnchor,
                constant: 28
            ),

            addRestaurantButton.leadingAnchor.constraint(
                equalTo:
                    emptyStateView.leadingAnchor
            ),

            addRestaurantButton.trailingAnchor.constraint(
                equalTo:
                    emptyStateView.trailingAnchor
            ),

            addRestaurantButton.heightAnchor.constraint(
                equalToConstant: 52
            ),

            emptyStateView.heightAnchor.constraint(
                greaterThanOrEqualTo:
                    scrollView.frameLayoutGuide.heightAnchor,
                constant: -80
            ),

            // ====================================================
            // RESTAURANT STATE
            // ====================================================

            restaurantStateView.topAnchor.constraint(
                equalTo:
                    contentView.topAnchor
            ),

            restaurantStateView.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor
            ),

            restaurantStateView.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor
            ),

            restaurantStateView.bottomAnchor.constraint(
                equalTo:
                    contentView.bottomAnchor,
                constant: -32
            ),

            // ====================================================
            // RESTAURANT HEADER
            // ====================================================

            restaurantImageView.topAnchor.constraint(
                equalTo:
                    restaurantStateView.topAnchor,
                constant: 20
            ),

            restaurantImageView.leadingAnchor.constraint(
                equalTo:
                    restaurantStateView.leadingAnchor,
                constant: 20
            ),

            restaurantImageView.widthAnchor.constraint(
                equalToConstant: 76
            ),

            restaurantImageView.heightAnchor.constraint(
                equalToConstant: 76
            ),

            restaurantNameLabel.topAnchor.constraint(
                equalTo:
                    restaurantImageView.topAnchor,
                constant: 4
            ),

            restaurantNameLabel.leadingAnchor.constraint(
                equalTo:
                    restaurantImageView.trailingAnchor,
                constant: 16
            ),

            restaurantNameLabel.trailingAnchor.constraint(
                equalTo:
                    restaurantStateView.trailingAnchor,
                constant: -20
            ),

            restaurantCategoryLabel.topAnchor.constraint(
                equalTo:
                    restaurantNameLabel.bottomAnchor,
                constant: 4
            ),

            restaurantCategoryLabel.leadingAnchor.constraint(
                equalTo:
                    restaurantNameLabel.leadingAnchor
            ),

            restaurantCategoryLabel.trailingAnchor.constraint(
                equalTo:
                    restaurantNameLabel.trailingAnchor
            ),

            restaurantAddressLabel.topAnchor.constraint(
                equalTo:
                    restaurantCategoryLabel.bottomAnchor,
                constant: 6
            ),

            restaurantAddressLabel.leadingAnchor.constraint(
                equalTo:
                    restaurantNameLabel.leadingAnchor
            ),

            restaurantAddressLabel.trailingAnchor.constraint(
                equalTo:
                    restaurantNameLabel.trailingAnchor
            ),

            // ====================================================
            // STATISTICS
            // ====================================================

            statisticsTitleLabel.topAnchor.constraint(
                equalTo:
                    restaurantImageView.bottomAnchor,
                constant: 32
            ),

            statisticsTitleLabel.leadingAnchor.constraint(
                equalTo:
                    restaurantStateView.leadingAnchor,
                constant: 20
            ),

            statisticsTitleLabel.trailingAnchor.constraint(
                equalTo:
                    restaurantStateView.trailingAnchor,
                constant: -20
            ),

            statisticsStackView.topAnchor.constraint(
                equalTo:
                    statisticsTitleLabel.bottomAnchor,
                constant: 12
            ),

            statisticsStackView.leadingAnchor.constraint(
                equalTo:
                    restaurantStateView.leadingAnchor,
                constant: 20
            ),

            statisticsStackView.trailingAnchor.constraint(
                equalTo:
                    restaurantStateView.trailingAnchor,
                constant: -20
            ),

            ratingCard.heightAnchor.constraint(
                equalToConstant: 110
            ),

            reviewsCard.heightAnchor.constraint(
                equalToConstant: 110
            ),

            // ====================================================
            // RATING CARD
            // ====================================================

            ratingIconView.topAnchor.constraint(
                equalTo:
                    ratingCard.topAnchor,
                constant: 16
            ),

            ratingIconView.leadingAnchor.constraint(
                equalTo:
                    ratingCard.leadingAnchor,
                constant: 16
            ),

            ratingIconView.widthAnchor.constraint(
                equalToConstant: 24
            ),

            ratingIconView.heightAnchor.constraint(
                equalToConstant: 24
            ),

            ratingValueLabel.topAnchor.constraint(
                equalTo:
                    ratingIconView.bottomAnchor,
                constant: 8
            ),

            ratingValueLabel.leadingAnchor.constraint(
                equalTo:
                    ratingCard.leadingAnchor,
                constant: 16
            ),

            ratingCaptionLabel.topAnchor.constraint(
                equalTo:
                    ratingValueLabel.bottomAnchor,
                constant: 2
            ),

            ratingCaptionLabel.leadingAnchor.constraint(
                equalTo:
                    ratingCard.leadingAnchor,
                constant: 16
            ),

            // ====================================================
            // REVIEWS CARD
            // ====================================================

            reviewsIconView.topAnchor.constraint(
                equalTo:
                    reviewsCard.topAnchor,
                constant: 16
            ),

            reviewsIconView.leadingAnchor.constraint(
                equalTo:
                    reviewsCard.leadingAnchor,
                constant: 16
            ),

            reviewsIconView.widthAnchor.constraint(
                equalToConstant: 24
            ),

            reviewsIconView.heightAnchor.constraint(
                equalToConstant: 24
            ),

            reviewsValueLabel.topAnchor.constraint(
                equalTo:
                    reviewsIconView.bottomAnchor,
                constant: 8
            ),

            reviewsValueLabel.leadingAnchor.constraint(
                equalTo:
                    reviewsCard.leadingAnchor,
                constant: 16
            ),

            reviewsCaptionLabel.topAnchor.constraint(
                equalTo:
                    reviewsValueLabel.bottomAnchor,
                constant: 2
            ),

            reviewsCaptionLabel.leadingAnchor.constraint(
                equalTo:
                    reviewsCard.leadingAnchor,
                constant: 16
            ),

            // ====================================================
            // DETAILS
            // ====================================================

            detailsTitleLabel.topAnchor.constraint(
                equalTo:
                    statisticsStackView.bottomAnchor,
                constant: 32
            ),

            detailsTitleLabel.leadingAnchor.constraint(
                equalTo:
                    restaurantStateView.leadingAnchor,
                constant: 20
            ),

            detailsTitleLabel.trailingAnchor.constraint(
                equalTo:
                    restaurantStateView.trailingAnchor,
                constant: -20
            ),

            detailsView.topAnchor.constraint(
                equalTo:
                    detailsTitleLabel.bottomAnchor,
                constant: 12
            ),

            detailsView.leadingAnchor.constraint(
                equalTo:
                    restaurantStateView.leadingAnchor,
                constant: 20
            ),

            detailsView.trailingAnchor.constraint(
                equalTo:
                    restaurantStateView.trailingAnchor,
                constant: -20
            ),

            // Address

            addressTitleLabel.topAnchor.constraint(
                equalTo:
                    detailsView.topAnchor,
                constant: 16
            ),

            addressTitleLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            addressValueLabel.topAnchor.constraint(
                equalTo:
                    addressTitleLabel.bottomAnchor,
                constant: 4
            ),

            addressValueLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            addressValueLabel.trailingAnchor.constraint(
                equalTo:
                    detailsView.trailingAnchor,
                constant: -16
            ),

            // Phone

            phoneTitleLabel.topAnchor.constraint(
                equalTo:
                    addressValueLabel.bottomAnchor,
                constant: 16
            ),

            phoneTitleLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            phoneValueLabel.topAnchor.constraint(
                equalTo:
                    phoneTitleLabel.bottomAnchor,
                constant: 4
            ),

            phoneValueLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            phoneValueLabel.trailingAnchor.constraint(
                equalTo:
                    detailsView.trailingAnchor,
                constant: -16
            ),

            // Website

            websiteTitleLabel.topAnchor.constraint(
                equalTo:
                    phoneValueLabel.bottomAnchor,
                constant: 16
            ),

            websiteTitleLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            websiteValueLabel.topAnchor.constraint(
                equalTo:
                    websiteTitleLabel.bottomAnchor,
                constant: 4
            ),

            websiteValueLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            websiteValueLabel.trailingAnchor.constraint(
                equalTo:
                    detailsView.trailingAnchor,
                constant: -16
            ),

            // Hours

            hoursTitleLabel.topAnchor.constraint(
                equalTo:
                    websiteValueLabel.bottomAnchor,
                constant: 16
            ),

            hoursTitleLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            hoursValueLabel.topAnchor.constraint(
                equalTo:
                    hoursTitleLabel.bottomAnchor,
                constant: 4
            ),

            hoursValueLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            hoursValueLabel.trailingAnchor.constraint(
                equalTo:
                    detailsView.trailingAnchor,
                constant: -16
            ),

            // Description

            descriptionTitleLabel.topAnchor.constraint(
                equalTo:
                    hoursValueLabel.bottomAnchor,
                constant: 16
            ),

            descriptionTitleLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            descriptionValueLabel.topAnchor.constraint(
                equalTo:
                    descriptionTitleLabel.bottomAnchor,
                constant: 4
            ),

            descriptionValueLabel.leadingAnchor.constraint(
                equalTo:
                    detailsView.leadingAnchor,
                constant: 16
            ),

            descriptionValueLabel.trailingAnchor.constraint(
                equalTo:
                    detailsView.trailingAnchor,
                constant: -16
            ),

            descriptionValueLabel.bottomAnchor.constraint(
                equalTo:
                    detailsView.bottomAnchor,
                constant: -16
            ),

            // ====================================================
            // LOCATION
            // ====================================================

            locationTitleLabel.topAnchor.constraint(
                equalTo:
                    detailsView.bottomAnchor,
                constant: 32
            ),

            locationTitleLabel.leadingAnchor.constraint(
                equalTo:
                    restaurantStateView.leadingAnchor,
                constant: 20
            ),

            locationTitleLabel.trailingAnchor.constraint(
                equalTo:
                    restaurantStateView.trailingAnchor,
                constant: -20
            ),

            mapView.topAnchor.constraint(
                equalTo:
                    locationTitleLabel.bottomAnchor,
                constant: 12
            ),

            mapView.leadingAnchor.constraint(
                equalTo:
                    restaurantStateView.leadingAnchor,
                constant: 20
            ),

            mapView.trailingAnchor.constraint(
                equalTo:
                    restaurantStateView.trailingAnchor,
                constant: -20
            ),

            mapView.heightAnchor.constraint(
                equalToConstant: 220
            ),

            // ====================================================
            // EDIT BUTTON
            // ====================================================

            editButton.topAnchor.constraint(
                equalTo:
                    mapView.bottomAnchor,
                constant: 20
            ),

            editButton.leadingAnchor.constraint(
                equalTo:
                    restaurantStateView.leadingAnchor,
                constant: 20
            ),

            editButton.trailingAnchor.constraint(
                equalTo:
                    restaurantStateView.trailingAnchor,
                constant: -20
            ),

            editButton.heightAnchor.constraint(
                equalToConstant: 52
            ),

            editButton.bottomAnchor.constraint(
                equalTo:
                    restaurantStateView.bottomAnchor,
                constant: -20
            )
        ])
    }

    // MARK: - Configure

    override func configure() {

        super.configure()

        view.backgroundColor = .white

        // ========================================================
        // SCROLL
        // ========================================================

        scrollView.showsVerticalScrollIndicator = false
        scrollView.alwaysBounceVertical = true

        // ========================================================
        // HEADER
        // ========================================================

        headerView.backgroundColor = .white

        titleLabel.text =
            Resources.Strings.MyRestaurant.title

        titleLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 22
            )

        titleLabel.textColor =
            UIColor(
                named: "primary"
            )

        refreshButton.tintColor =
            UIColor(
                named: "on-surface-variant"
            )

        deleteButton.tintColor =
            UIColor(
                named: "primary"
            )

        // ========================================================
        // EMPTY STATE
        // ========================================================

        emptyIconView.backgroundColor =
            UIColor(
                named: "surface-container"
            )

        emptyIconView.layer.cornerRadius = 44

        emptyIconImageView.image =
            UIImage(
                systemName:
                    "building.2.fill"
            )

        emptyIconImageView.tintColor =
            UIColor(
                named: "primary"
            )

        emptyIconImageView.contentMode =
            .scaleAspectFit

        emptyIconImageView.isUserInteractionEnabled =
            false

        emptyIconView.isUserInteractionEnabled =
            false

        emptyTitleLabel.text =
            Resources.Strings.MyRestaurant.addTitle

        emptyTitleLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 24
            )

        emptyTitleLabel.textColor =
            .label

        emptyTitleLabel.textAlignment =
            .center

        emptyDescriptionLabel.text =
            Resources.Strings.MyRestaurant.addDescription

        emptyDescriptionLabel.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )

        emptyDescriptionLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        emptyDescriptionLabel.textAlignment =
            .center

        emptyDescriptionLabel.numberOfLines = 0

        addRestaurantButton.backgroundColor =
            UIColor(
                named: "primary"
            )

        addRestaurantButton.layer.cornerRadius = 14

        addRestaurantButton.setTitle(
            Resources.Strings.MyRestaurant.addButton,
            for: .normal
        )

        addRestaurantButton.setTitleColor(
            UIColor(
                named: "whiteColor"
            ),
            for: .normal
        )

        addRestaurantButton.titleLabel?.font =
            Resources.Fonts.Inter.semiBold(
                size: 17
            )

        // ========================================================
        // RESTAURANT
        // ========================================================

        restaurantImageView.contentMode =
            .scaleAspectFill

        restaurantImageView.clipsToBounds = true

        restaurantImageView.layer.cornerRadius = 12

        restaurantNameLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 22
            )

        restaurantNameLabel.textColor =
            .label

        restaurantCategoryLabel.font =
            Resources.Fonts.Inter.regular(
                size: 14
            )

        restaurantCategoryLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        restaurantAddressLabel.font =
            Resources.Fonts.Inter.regular(
                size: 13
            )

        restaurantAddressLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )

        // ========================================================
        // STATISTICS
        // ========================================================

        statisticsTitleLabel.text =
            Resources.Strings.MyRestaurant.statistics

        statisticsTitleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 18
            )

        statisticsTitleLabel.textColor =
            .label

        statisticsStackView.axis =
            .horizontal

        statisticsStackView.spacing = 12

        statisticsStackView.distribution =
            .fillEqually

        configureStatisticsCard(
            card:
                ratingCard,
            iconView:
                ratingIconView,
            icon:
                "star.fill",
            valueLabel:
                ratingValueLabel,
            captionLabel:
                ratingCaptionLabel,
            caption:
                Resources.Strings.MyRestaurant.averageRating
        )

        configureStatisticsCard(
            card:
                reviewsCard,
            iconView:
                reviewsIconView,
            icon:
                "text.bubble.fill",
            valueLabel:
                reviewsValueLabel,
            captionLabel:
                reviewsCaptionLabel,
            caption:
                Resources.Strings.MyRestaurant.reviews
        )

        // ========================================================
        // DETAILS
        // ========================================================

        detailsTitleLabel.text =
            Resources.Strings.MyRestaurant.details

        detailsTitleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 18
            )

        detailsTitleLabel.textColor =
            .label

        detailsView.backgroundColor =
            UIColor(
                named:
                    "surface-container"
            )

        detailsView.layer.cornerRadius = 12

        configureDetailLabel(
            addressTitleLabel,
            text:
                Resources.Strings.MyRestaurant.address
        )

        configureDetailLabel(
            phoneTitleLabel,
            text:
                Resources.Strings.MyRestaurant.phone
        )

        configureDetailLabel(
            websiteTitleLabel,
            text:
                Resources.Strings.MyRestaurant.website
        )

        configureDetailLabel(
            hoursTitleLabel,
            text:
                Resources.Strings.MyRestaurant.openingHours
        )

        configureDetailLabel(
            descriptionTitleLabel,
            text:
                Resources.Strings.MyRestaurant.description
        )

        configureValueLabel(
            addressValueLabel
        )

        configureValueLabel(
            phoneValueLabel
        )

        configureValueLabel(
            websiteValueLabel
        )

        configureValueLabel(
            hoursValueLabel
        )

        configureValueLabel(
            descriptionValueLabel
        )

        // ========================================================
        // CLICKABLE VALUES
        // ========================================================

        addressValueLabel.textColor =
            UIColor(
                named: "primary"
            )

        phoneValueLabel.textColor =
            UIColor(
                named: "primary"
            )

        websiteValueLabel.textColor =
            UIColor(
                named: "primary"
            )

        addressValueLabel.isUserInteractionEnabled = true
        phoneValueLabel.isUserInteractionEnabled = true
        websiteValueLabel.isUserInteractionEnabled = true

        // ========================================================
        // LOCATION MAP
        // ========================================================

        locationTitleLabel.text =
            NSLocalizedString(
                "add_restaurant_location",
                comment: ""
            )

        locationTitleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 18
            )

        locationTitleLabel.textColor =
            .label

        mapView.layer.cornerRadius = 16

        mapView.clipsToBounds = true

        mapView.showsCompass = true

        mapView.showsScale = false

        mapView.isScrollEnabled = true

        mapView.isZoomEnabled = true

        mapView.isRotateEnabled = false

        mapView.isPitchEnabled = false

        // ========================================================
        // EDIT
        // ========================================================

        editButton.backgroundColor =
            UIColor(
                named:
                    "surface-container"
            )

        editButton.layer.cornerRadius = 14

        editButton.setTitle(
            Resources.Strings.MyRestaurant.edit,
            for: .normal
        )

        editButton.setTitleColor(
            UIColor(
                named:
                    "primary"
            ),
            for: .normal
        )

        editButton.titleLabel?.font =
            Resources.Fonts.Inter.semiBold(
                size: 16
            )

        // ========================================================
        // INITIAL STATE
        // ========================================================

        emptyStateView.isHidden = false

        restaurantStateView.isHidden = true

        deleteButton.isHidden = true

        deleteButton.isEnabled = false
    }
}

// MARK: - Private

private extension MyRestaurantController {

    // MARK: Actions

    func setupActions() {

        addRestaurantButton.addTarget(
            self,
            action:
                #selector(
                    addRestaurantTapped
                ),
            for:
                .touchUpInside
        )

        refreshButton.addTarget(
            self,
            action:
                #selector(
                    refreshTapped
                ),
            for:
                .touchUpInside
        )

        deleteButton.addTarget(
            self,
            action:
                #selector(
                    deleteRestaurantTapped
                ),
            for:
                .touchUpInside
        )

        editButton.addTarget(
            self,
            action:
                #selector(
                    editRestaurantTapped
                ),
            for:
                .touchUpInside
        )

        // Address

        let addressTap =
            UITapGestureRecognizer(
                target:
                    self,
                action:
                    #selector(
                        addressTapped
                    )
            )

        addressValueLabel.addGestureRecognizer(
            addressTap
        )

        // Phone

        let phoneTap =
            UITapGestureRecognizer(
                target:
                    self,
                action:
                    #selector(
                        phoneTapped
                    )
            )

        phoneValueLabel.addGestureRecognizer(
            phoneTap
        )

        // Website

        let websiteTap =
            UITapGestureRecognizer(
                target:
                    self,
                action:
                    #selector(
                        websiteTapped
                    )
            )

        websiteValueLabel.addGestureRecognizer(
            websiteTap
        )
    }

    @objc
    func addRestaurantTapped() {

        let controller =
            AddRestaurantController()

        navigationController?.pushViewController(
            controller,
            animated: true
        )
    }

    @objc
    func refreshTapped() {

        loadRestaurant()
    }

    @objc
    func editRestaurantTapped() {

        guard let restaurant else {
            return
        }

        let controller =
            AddRestaurantController(
                restaurant:
                    restaurant
            )

        navigationController?.pushViewController(
            controller,
            animated: true
        )
    }

    // MARK: - Clickable Address

    @objc
    func addressTapped() {

        guard
            let restaurant,
            !restaurant.address
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                )
                .isEmpty
        else {
            return
        }

        openAddressInMaps(
            restaurant
        )
    }

    // MARK: - Clickable Phone

    @objc
    func phoneTapped() {

        guard
            let restaurant
        else {
            return
        }

        let phone =
            restaurant.phone
                .trimmingCharacters(
                    in:
                        .whitespacesAndNewlines
                )

        guard !phone.isEmpty else {
            return
        }

        let cleanedPhone =
            phone.filter {
                $0.isNumber || $0 == "+"
            }

        guard !cleanedPhone.isEmpty else {
            return
        }

        guard
            let url =
                URL(
                    string:
                        "tel://\(cleanedPhone)"
                )
        else {
            return
        }

        UIApplication.shared.open(
            url
        )
    }

    // MARK: - Clickable Website

    @objc
    func websiteTapped() {

        guard
            let restaurant
        else {
            return
        }

        var website =
            restaurant.website
                .trimmingCharacters(
                    in:
                        .whitespacesAndNewlines
                )

        guard !website.isEmpty else {
            return
        }

        if !website.hasPrefix(
            "http://"
        ) &&
        !website.hasPrefix(
            "https://"
        ) {

            website =
                "https://\(website)"
        }

        guard
            let url =
                URL(
                    string:
                        website
                )
        else {
            return
        }

        UIApplication.shared.open(
            url
        )
    }

    // MARK: - Address → Apple Maps

    func openAddressInMaps(
        _ restaurant: Restaurant
    ) {

        let latitude =
            restaurant.latitude

        let longitude =
            restaurant.longitude

        // If restaurant has valid coordinates,
        // open the exact selected location.

        if latitude != 0 ||
            longitude != 0 {

            let coordinate =
                CLLocationCoordinate2D(
                    latitude:
                        latitude,
                    longitude:
                        longitude
                )

            let placemark =
                MKPlacemark(
                    coordinate:
                        coordinate
                )

            let mapItem =
                MKMapItem(
                    placemark:
                        placemark
                )

            mapItem.name =
                restaurant.name

            mapItem.openInMaps(
                launchOptions: [
                    MKLaunchOptionsDirectionsModeKey:
                        MKLaunchOptionsDirectionsModeDriving
                ]
            )

            return
        }

        // Fallback:
        // search by restaurant address.

        let encodedAddress =
            restaurant.address
                .addingPercentEncoding(
                    withAllowedCharacters:
                        .urlQueryAllowed
                )

        guard
            let encodedAddress
        else {
            return
        }

        guard
            let url =
                URL(
                    string:
                        "http://maps.apple.com/?address=\(encodedAddress)"
                )
        else {
            return
        }

        UIApplication.shared.open(
            url
        )
    }

    // MARK: Delete

    @objc
    func deleteRestaurantTapped() {

        guard restaurant != nil else {
            return
        }

        let alert =
            UIAlertController(
                title:
                    Resources.Strings.MyRestaurant.deleteTitle,
                message:
                    Resources.Strings.MyRestaurant.deleteMessage,
                preferredStyle:
                    .alert
            )

        alert.addAction(
            UIAlertAction(
                title:
                    Resources.Strings.Common.cancel,
                style:
                    .cancel
            )
        )

        alert.addAction(
            UIAlertAction(
                title:
                    Resources.Strings.Common.delete,
                style:
                    .destructive
            ) { [weak self] _ in

                self?.deleteRestaurant()
            }
        )

        present(
            alert,
            animated: true
        )
    }

    func deleteRestaurant() {

        deleteButton.isEnabled = false
        refreshButton.isEnabled = false
        editButton.isEnabled = false

        Task { [weak self] in

            guard let self else {
                return
            }

            do {

                try await networkService
                    .deleteMyRestaurant()

                await MainActor.run {

                    self.restaurant = nil

                    self.showEmptyState()

                    self.deleteButton.isHidden = true
                    self.deleteButton.isEnabled = false

                    self.refreshButton.isEnabled = true

                    self.showDeleteSuccess()
                }

            } catch {

                print(
                    "❌ Delete restaurant failed:",
                    error
                )

                await MainActor.run {

                    self.deleteButton.isEnabled = true
                    self.refreshButton.isEnabled = true
                    self.editButton.isEnabled = true

                    self.showError(
                        message:
                            Resources.Strings.MyRestaurant.deleteError
                    )
                }
            }
        }
    }

    // MARK: Load Restaurant

    func loadRestaurant() {

        Task { [weak self] in

            guard let self else {
                return
            }

            do {

                let restaurant =
                    try await networkService
                        .fetchMyRestaurant()

                await MainActor.run {

                    self.restaurant =
                        restaurant

                    self.showRestaurant(
                        restaurant
                    )
                }

            } catch {

                await MainActor.run {

                    if case NetworkError.notFound = error {

                        self.restaurant = nil

                        self.showEmptyState()

                    } else {

                        print(
                            "❌ My restaurant error:",
                            error
                        )

                        self.showEmptyState()
                    }
                }
            }
        }
    }

    // MARK: State

    func showEmptyState() {

        emptyStateView.isHidden = false
        restaurantStateView.isHidden = true

        addRestaurantButton.isHidden = false
        addRestaurantButton.isEnabled = true
        addRestaurantButton.isUserInteractionEnabled = true

        deleteButton.isHidden = true
        deleteButton.isEnabled = false

        editButton.isEnabled = true

        view.bringSubviewToFront(
            scrollView
        )
    }

    func showRestaurant(
        _ restaurant: Restaurant
    ) {

        emptyStateView.isHidden = true
        restaurantStateView.isHidden = false

        deleteButton.isHidden = false
        deleteButton.isEnabled = true

        restaurantNameLabel.text =
            restaurant.name

        restaurantCategoryLabel.text =
            localizedCategory(
                restaurant.category
            )

        restaurantAddressLabel.text =
            restaurant.address

        ratingValueLabel.text =
            restaurant.rating

        reviewsValueLabel.text =
            "\(restaurant.reviewCount)"

        addressValueLabel.text =
            restaurant.address.isEmpty
            ? Resources.Strings.Common.notProvided
            : restaurant.address

        phoneValueLabel.text =
            restaurant.phone.isEmpty
            ? Resources.Strings.Common.notProvided
            : restaurant.phone

        websiteValueLabel.text =
            restaurant.website.isEmpty
            ? Resources.Strings.Common.notProvided
            : restaurant.website

        hoursValueLabel.text =
            makeOpeningHours(
                restaurant
            )

        descriptionValueLabel.text =
            restaurant.description.isEmpty
            ? Resources.Strings.Common.noDescription
            : restaurant.description

        configureMap(
            restaurant
        )

        loadRestaurantImage(
            restaurant
        )
    }

    // MARK: Localization

    func localizedCategory(
        _ category: String
    ) -> String {

        let normalized =
            category
                .trimmingCharacters(
                    in:
                        .whitespacesAndNewlines
                )
                .lowercased()

        guard
            let restaurantCategory =
                RestaurantCategory.allCases
                    .first(
                        where: {
                            $0.rawValue
                                .lowercased()
                            ==
                            normalized
                        }
                    )
        else {
            return category
        }

        return restaurantCategory.localizedTitle
    }

    // MARK: Statistics

    func configureStatisticsCard(
        card: UIView,
        iconView: UIImageView,
        icon: String,
        valueLabel: UILabel,
        captionLabel: UILabel,
        caption: String
    ) {

        card.backgroundColor =
            UIColor(
                named:
                    "surface-container"
            )

        card.layer.cornerRadius = 12

        iconView.image =
            UIImage(
                systemName:
                    icon
            )

        iconView.tintColor =
            UIColor(
                named:
                    "primary"
            )

        iconView.contentMode =
            .scaleAspectFit

        valueLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 24
            )

        valueLabel.textColor =
            .label

        captionLabel.text =
            caption

        captionLabel.font =
            Resources.Fonts.Inter.regular(
                size: 12
            )

        captionLabel.textColor =
            UIColor(
                named:
                    "on-surface-variant"
            )
    }

    // MARK: Details

    func configureDetailLabel(
        _ label: UILabel,
        text: String
    ) {

        label.text =
            text

        label.font =
            Resources.Fonts.Inter.semiBold(
                size: 13
            )

        label.textColor =
            .label
    }

    func configureValueLabel(
        _ label: UILabel
    ) {

        label.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )

        label.textColor =
            .label

        label.numberOfLines = 0
    }

    // MARK: Opening Hours

    func makeOpeningHours(
        _ restaurant: Restaurant
    ) -> String {

        guard
            let opening = restaurant.openingTime,
            let closing = restaurant.closingTime,
            !opening.isEmpty,
            !closing.isEmpty
        else {
            return Resources.Strings.Common.notProvided
        }

        let openingFormatted = formatTime(opening)
        let closingFormatted = formatTime(closing)

        return "\(openingFormatted) – \(closingFormatted)"
    }

    func formatTime(
        _ time: String
    ) -> String {

        let components = time.split(separator: ":")

        guard components.count >= 2 else {
            return time
        }

        return "\(components[0]):\(components[1])"
    }

    // MARK: Map

    func configureMap(
        _ restaurant: Restaurant
    ) {

        let latitude =
            restaurant.latitude

        let longitude =
            restaurant.longitude

        guard latitude != 0 ||
                longitude != 0
        else {

            mapView.isHidden = true
            locationTitleLabel.isHidden = true

            return
        }

        mapView.isHidden = false
        locationTitleLabel.isHidden = false

        mapView.removeAnnotations(
            mapView.annotations
        )

        let coordinate =
            CLLocationCoordinate2D(
                latitude:
                    latitude,
                longitude:
                    longitude
            )

        let region =
            MKCoordinateRegion(
                center:
                    coordinate,
                latitudinalMeters:
                    1000,
                longitudinalMeters:
                    1000
            )

        mapView.setRegion(
            region,
            animated: false
        )

        let annotation =
            MKPointAnnotation()

        annotation.coordinate =
            coordinate

        annotation.title =
            restaurant.name

        annotation.subtitle =
            restaurant.address

        mapView.addAnnotation(
            annotation
        )
    }

    // MARK: Image

    func loadRestaurantImage(
        _ restaurant: Restaurant
    ) {

        guard
            let url =
                restaurant.imageURL
        else {

            restaurantImageView.image =
                UIImage(
                    systemName:
                        "fork.knife"
                )

            restaurantImageView.tintColor =
                UIColor(
                    named:
                        "on-surface-variant"
                )

            return
        }

        URLSession.shared.dataTask(
            with:
                url
        ) { [weak self] data, _, error in

            guard
                error == nil,
                let data,
                let image =
                    UIImage(
                        data:
                            data
                    )
            else {
                return
            }

            DispatchQueue.main.async {

                self?
                    .restaurantImageView
                    .image =
                    image
            }

        }.resume()
    }

    // MARK: Alerts

    func showDeleteSuccess() {

        let alert =
            UIAlertController(
                title:
                    Resources.Strings.Common.success,
                message:
                    Resources.Strings.MyRestaurant.deleteSuccess,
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
            animated: true
        )
    }

    func showError(
        message: String
    ) {

        let alert =
            UIAlertController(
                title:
                    Resources.Strings.Common.error,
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
            animated: true
        )
    }
}
