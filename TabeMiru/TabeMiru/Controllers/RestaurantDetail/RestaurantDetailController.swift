//
//  RestaurantDetail.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 17/08/26.
//

import UIKit
import MapKit

final class RestaurantDetailController: BaseController {
    
    // MARK: - Properties
    
    private let restaurant: Restaurant
    private let networkService = NetworkService()
    
    private var reviews: [Review] = []
    
    // MARK: - Views
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    // MARK: Hero
    
    private let heroImageView = UIImageView()
    private let navigationBarView = UIView()
    private let backButton = UIButton(type: .system)
    private let shareButton = UIButton(type: .system)
    private let favoriteButton = UIButton(type: .system)
    
    // MARK: Header Card
    
    private let headerCard = UIView()
    
    private let titleLabel = UILabel()
    private let ratingImageView = UIImageView()
    private let ratingLabel = UILabel()
    private let reviewsLabel = UILabel()
    private let separatorView1 = UIView()
    private let restaurantIconView = UIImageView()
    private let categoryLabel = UILabel()
    private let separatorView2 = UIView()
    private let descriptionLabel = UILabel()
    
    // MARK: Info
    
    private let detailsCard = UIView()
    
    private let addressIconView = UIImageView()
    private let addressTitleLabel = UILabel()
    private let addressLabel = UILabel()
    
    private let detailsSeparator = UIView()
    
    private let hoursIconView = UIImageView()
    private let hoursTitleLabel = UILabel()
    private let hoursLabel = UILabel()
    
    // MARK: Contact
    
    private let contactCard = UIView()
    
    private let phoneIconView = UIImageView()
    private let phoneTitleLabel = UILabel()
    private let phoneLabel = UILabel()
    
    private let contactSeparator = UIView()
    
    private let websiteIconView = UIImageView()
    private let websiteTitleLabel = UILabel()
    private let websiteLabel = UILabel()
    
    // MARK: Location
    
    private let locationTitleLabel = UILabel()
    private let mapView = MKMapView()
    private let directionsButton = UIButton(type: .system)
    
    // MARK: Reviews
    
    private let reviewsTitleLabel = UILabel()
    private let reviewsStackView = UIStackView()
    private let seeAllReviewsButton = UIButton(type: .system)
    private let writeReviewButton = UIButton(type: .system)
    
    private var seeAllReviewsHeightConstraint: NSLayoutConstraint!
    private var writeReviewTopConstraint: NSLayoutConstraint!
    
    // MARK: - Init
    
    init(restaurant: Restaurant) {
        self.restaurant = restaurant
        
        super.init(
            nibName: nil,
            bundle: nil
        )
        
        hidesBottomBarWhenPushed = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureRestaurant()
        configureMap()
        loadReviews()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.setNavigationBarHidden(
            true,
            animated: false
        )
        
        tabBarController?.tabBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        navigationController?.setNavigationBarHidden(
            false,
            animated: false
        )
        
        tabBarController?.tabBar.isHidden = false
    }
    
    // MARK: - Add Views
    
    override func addViews() {
        
        view.addSubview(scrollView)
        
        scrollView.addSubview(contentView)
        
        contentView.addSubview(heroImageView)
        
        view.addSubview(navigationBarView)
        
        navigationBarView.addSubview(backButton)
        navigationBarView.addSubview(shareButton)
        navigationBarView.addSubview(favoriteButton)
        
        contentView.addSubview(headerCard)
        
        headerCard.addSubview(titleLabel)
        headerCard.addSubview(ratingImageView)
        headerCard.addSubview(ratingLabel)
        headerCard.addSubview(reviewsLabel)
        headerCard.addSubview(separatorView1)
        headerCard.addSubview(restaurantIconView)
        headerCard.addSubview(categoryLabel)
        headerCard.addSubview(separatorView2)
        headerCard.addSubview(descriptionLabel)
        
        contentView.addSubview(detailsCard)
        
        detailsCard.addSubview(addressIconView)
        detailsCard.addSubview(addressTitleLabel)
        detailsCard.addSubview(addressLabel)
        detailsCard.addSubview(detailsSeparator)
        detailsCard.addSubview(hoursIconView)
        detailsCard.addSubview(hoursTitleLabel)
        detailsCard.addSubview(hoursLabel)
        
        contentView.addSubview(contactCard)
        
        contactCard.addSubview(phoneIconView)
        contactCard.addSubview(phoneTitleLabel)
        contactCard.addSubview(phoneLabel)
        contactCard.addSubview(contactSeparator)
        contactCard.addSubview(websiteIconView)
        contactCard.addSubview(websiteTitleLabel)
        contactCard.addSubview(websiteLabel)
        
        contentView.addSubview(locationTitleLabel)
        contentView.addSubview(mapView)
        mapView.addSubview(directionsButton)
        
        contentView.addSubview(reviewsTitleLabel)
        contentView.addSubview(reviewsStackView)
        contentView.addSubview(seeAllReviewsButton)
        contentView.addSubview(writeReviewButton)
    }
    
    // MARK: - Layout
    
    override func layoutViews() {
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        heroImageView.translatesAutoresizingMaskIntoConstraints = false
        
        navigationBarView.translatesAutoresizingMaskIntoConstraints = false
        backButton.translatesAutoresizingMaskIntoConstraints = false
        shareButton.translatesAutoresizingMaskIntoConstraints = false
        favoriteButton.translatesAutoresizingMaskIntoConstraints = false
        
        headerCard.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        ratingImageView.translatesAutoresizingMaskIntoConstraints = false
        ratingLabel.translatesAutoresizingMaskIntoConstraints = false
        reviewsLabel.translatesAutoresizingMaskIntoConstraints = false
        separatorView1.translatesAutoresizingMaskIntoConstraints = false
        restaurantIconView.translatesAutoresizingMaskIntoConstraints = false
        categoryLabel.translatesAutoresizingMaskIntoConstraints = false
        separatorView2.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        
        detailsCard.translatesAutoresizingMaskIntoConstraints = false
        
        addressIconView.translatesAutoresizingMaskIntoConstraints = false
        addressTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        addressLabel.translatesAutoresizingMaskIntoConstraints = false
        detailsSeparator.translatesAutoresizingMaskIntoConstraints = false
        hoursIconView.translatesAutoresizingMaskIntoConstraints = false
        hoursTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        hoursLabel.translatesAutoresizingMaskIntoConstraints = false
        
        contactCard.translatesAutoresizingMaskIntoConstraints = false
        
        phoneIconView.translatesAutoresizingMaskIntoConstraints = false
        phoneTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        phoneLabel.translatesAutoresizingMaskIntoConstraints = false
        contactSeparator.translatesAutoresizingMaskIntoConstraints = false
        websiteIconView.translatesAutoresizingMaskIntoConstraints = false
        websiteTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        websiteLabel.translatesAutoresizingMaskIntoConstraints = false
        
        locationTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        mapView.translatesAutoresizingMaskIntoConstraints = false
        directionsButton.translatesAutoresizingMaskIntoConstraints = false
        
        reviewsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        reviewsStackView.translatesAutoresizingMaskIntoConstraints = false
        seeAllReviewsButton.translatesAutoresizingMaskIntoConstraints = false
        writeReviewButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            // MARK: ScrollView
            
            scrollView.topAnchor.constraint(
                equalTo: view.topAnchor
            ),
            
            scrollView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            
            scrollView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            
            scrollView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            ),
            
            // MARK: Content
            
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
            ),
            
            // MARK: Hero
            
            heroImageView.topAnchor.constraint(
                equalTo: contentView.topAnchor
            ),
            
            heroImageView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor
            ),
            
            heroImageView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor
            ),
            
            heroImageView.heightAnchor.constraint(
                equalToConstant: 400
            ),
            
            // MARK: Navigation Bar
            
            navigationBarView.topAnchor.constraint(
                equalTo: view.topAnchor
            ),
            
            navigationBarView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            
            navigationBarView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            
            navigationBarView.heightAnchor.constraint(
                equalToConstant: 110
            ),
            
            // MARK: Back Button
            
            backButton.topAnchor.constraint(
                equalTo: navigationBarView.bottomAnchor,
                constant: -56
            ),
            
            backButton.leadingAnchor.constraint(
                equalTo: navigationBarView.leadingAnchor,
                constant: 20
            ),
            
            backButton.widthAnchor.constraint(
                equalToConstant: 40
            ),
            
            backButton.heightAnchor.constraint(
                equalToConstant: 40
            ),
            
            // MARK: Favorite Button
            
            favoriteButton.topAnchor.constraint(
                equalTo: backButton.topAnchor
            ),
            
            favoriteButton.trailingAnchor.constraint(
                equalTo: navigationBarView.trailingAnchor,
                constant: -20
            ),
            
            favoriteButton.widthAnchor.constraint(
                equalToConstant: 40
            ),
            
            favoriteButton.heightAnchor.constraint(
                equalToConstant: 40
            ),
            
            // MARK: Share Button
            
            shareButton.topAnchor.constraint(
                equalTo: backButton.topAnchor
            ),
            
            shareButton.trailingAnchor.constraint(
                equalTo: favoriteButton.leadingAnchor,
                constant: -20
            ),
            
            shareButton.widthAnchor.constraint(
                equalToConstant: 40
            ),
            
            shareButton.heightAnchor.constraint(
                equalToConstant: 40
            ),
            
            // MARK: Header Card
            
            headerCard.topAnchor.constraint(
                equalTo: heroImageView.bottomAnchor,
                constant: -38
            ),
            
            headerCard.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 20
            ),
            
            headerCard.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -20
            ),
            
            // MARK: Title
            
            titleLabel.topAnchor.constraint(
                equalTo: headerCard.topAnchor,
                constant: 24
            ),
            
            titleLabel.leadingAnchor.constraint(
                equalTo: headerCard.leadingAnchor,
                constant: 20
            ),
            
            titleLabel.trailingAnchor.constraint(
                equalTo: headerCard.trailingAnchor,
                constant: -20
            ),
            
            // MARK: Rating Star
            
            ratingImageView.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor,
                constant: 14
            ),
            
            ratingImageView.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            
            ratingImageView.widthAnchor.constraint(
                equalToConstant: 18
            ),
            
            ratingImageView.heightAnchor.constraint(
                equalToConstant: 18
            ),
            
            // MARK: Rating
            
            ratingLabel.leadingAnchor.constraint(
                equalTo: ratingImageView.trailingAnchor,
                constant: 6
            ),
            
            ratingLabel.centerYAnchor.constraint(
                equalTo: ratingImageView.centerYAnchor
            ),
            
            // MARK: Reviews Count
            
            reviewsLabel.leadingAnchor.constraint(
                equalTo: ratingLabel.trailingAnchor,
                constant: 5
            ),
            
            reviewsLabel.centerYAnchor.constraint(
                equalTo: ratingLabel.centerYAnchor
            ),
            
            // MARK: Separator 1
            
            separatorView1.leadingAnchor.constraint(
                equalTo: reviewsLabel.trailingAnchor,
                constant: 18
            ),
            
            separatorView1.centerYAnchor.constraint(
                equalTo: ratingLabel.centerYAnchor
            ),
            
            separatorView1.widthAnchor.constraint(
                equalToConstant: 5
            ),
            
            separatorView1.heightAnchor.constraint(
                equalToConstant: 5
            ),
            
            // MARK: Restaurant Icon
            
            restaurantIconView.leadingAnchor.constraint(
                equalTo: separatorView1.trailingAnchor,
                constant: 18
            ),
            
            restaurantIconView.centerYAnchor.constraint(
                equalTo: ratingLabel.centerYAnchor
            ),
            
            restaurantIconView.widthAnchor.constraint(
                equalToConstant: 18
            ),
            
            restaurantIconView.heightAnchor.constraint(
                equalToConstant: 18
            ),
            
            // MARK: Category
            
            categoryLabel.leadingAnchor.constraint(
                equalTo: restaurantIconView.trailingAnchor,
                constant: 5
            ),
            
            categoryLabel.centerYAnchor.constraint(
                equalTo: ratingLabel.centerYAnchor
            ),
            
            // MARK: Separator 2
            
            separatorView2.leadingAnchor.constraint(
                equalTo: categoryLabel.trailingAnchor,
                constant: 18
            ),
            
            separatorView2.centerYAnchor.constraint(
                equalTo: ratingLabel.centerYAnchor
            ),
            
            separatorView2.widthAnchor.constraint(
                equalToConstant: 5
            ),
            
            separatorView2.heightAnchor.constraint(
                equalToConstant: 5
            ),
            
            // MARK: Description
            
            descriptionLabel.topAnchor.constraint(
                equalTo: ratingImageView.bottomAnchor,
                constant: 22
            ),
            
            descriptionLabel.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            
            descriptionLabel.trailingAnchor.constraint(
                equalTo: headerCard.trailingAnchor,
                constant: -24
            ),
            
            descriptionLabel.bottomAnchor.constraint(
                equalTo: headerCard.bottomAnchor,
                constant: -32
            ),
            
            // MARK: Details Card
            
            detailsCard.topAnchor.constraint(
                equalTo: headerCard.bottomAnchor,
                constant: 40
            ),
            
            detailsCard.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 32
            ),
            
            detailsCard.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -32
            ),
            
            // MARK: Address Icon
            
            addressIconView.topAnchor.constraint(
                equalTo: detailsCard.topAnchor,
                constant: 24
            ),
            
            addressIconView.leadingAnchor.constraint(
                equalTo: detailsCard.leadingAnchor,
                constant: 28
            ),
            
            addressIconView.widthAnchor.constraint(
                equalToConstant: 30
            ),
            
            addressIconView.heightAnchor.constraint(
                equalToConstant: 30
            ),
            
            // MARK: Address Title
            
            addressTitleLabel.topAnchor.constraint(
                equalTo: addressIconView.topAnchor
            ),
            
            addressTitleLabel.leadingAnchor.constraint(
                equalTo: addressIconView.trailingAnchor,
                constant: 20
            ),
            
            addressTitleLabel.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor,
                constant: -20
            ),
            
            // MARK: Address
            
            addressLabel.topAnchor.constraint(
                equalTo: addressTitleLabel.bottomAnchor,
                constant: 4
            ),
            
            addressLabel.leadingAnchor.constraint(
                equalTo: addressTitleLabel.leadingAnchor
            ),
            
            addressLabel.trailingAnchor.constraint(
                equalTo: addressTitleLabel.trailingAnchor
            ),
            
            // MARK: Details Separator
            
            detailsSeparator.topAnchor.constraint(
                equalTo: addressLabel.bottomAnchor,
                constant: 28
            ),
            
            detailsSeparator.leadingAnchor.constraint(
                equalTo: detailsCard.leadingAnchor,
                constant: 28
            ),
            
            detailsSeparator.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor,
                constant: -28
            ),
            
            detailsSeparator.heightAnchor.constraint(
                equalToConstant: 1
            ),
            
            // MARK: Hours Icon
            
            hoursIconView.topAnchor.constraint(
                equalTo: detailsSeparator.bottomAnchor,
                constant: 24
            ),
            
            hoursIconView.leadingAnchor.constraint(
                equalTo: addressIconView.leadingAnchor
            ),
            
            hoursIconView.widthAnchor.constraint(
                equalToConstant: 30
            ),
            
            hoursIconView.heightAnchor.constraint(
                equalToConstant: 30
            ),
            
            // MARK: Hours Title
            
            hoursTitleLabel.topAnchor.constraint(
                equalTo: hoursIconView.topAnchor
            ),
            
            hoursTitleLabel.leadingAnchor.constraint(
                equalTo: addressTitleLabel.leadingAnchor
            ),
            
            // MARK: Hours
            
            hoursLabel.topAnchor.constraint(
                equalTo: hoursTitleLabel.bottomAnchor,
                constant: 4
            ),
            
            hoursLabel.leadingAnchor.constraint(
                equalTo: hoursTitleLabel.leadingAnchor
            ),
            
            hoursLabel.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor,
                constant: -20
            ),
            
            hoursLabel.bottomAnchor.constraint(
                equalTo: detailsCard.bottomAnchor,
                constant: -24
            ),
            
            // MARK: Contact Card
            
            contactCard.topAnchor.constraint(
                equalTo: detailsCard.bottomAnchor,
                constant: 24
            ),
            
            contactCard.leadingAnchor.constraint(
                equalTo: detailsCard.leadingAnchor
            ),
            
            contactCard.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor
            ),
            
            // MARK: Phone Icon
            
            phoneIconView.topAnchor.constraint(
                equalTo: contactCard.topAnchor,
                constant: 24
            ),
            
            phoneIconView.leadingAnchor.constraint(
                equalTo: contactCard.leadingAnchor,
                constant: 28
            ),
            
            phoneIconView.widthAnchor.constraint(
                equalToConstant: 30
            ),
            
            phoneIconView.heightAnchor.constraint(
                equalToConstant: 30
            ),
            
            // MARK: Phone Title
            
            phoneTitleLabel.topAnchor.constraint(
                equalTo: phoneIconView.topAnchor
            ),
            
            phoneTitleLabel.leadingAnchor.constraint(
                equalTo: phoneIconView.trailingAnchor,
                constant: 20
            ),
            
            phoneTitleLabel.trailingAnchor.constraint(
                equalTo: contactCard.trailingAnchor,
                constant: -20
            ),
            
            // MARK: Phone
            
            phoneLabel.topAnchor.constraint(
                equalTo: phoneTitleLabel.bottomAnchor,
                constant: 4
            ),
            
            phoneLabel.leadingAnchor.constraint(
                equalTo: phoneTitleLabel.leadingAnchor
            ),
            
            phoneLabel.trailingAnchor.constraint(
                equalTo: phoneTitleLabel.trailingAnchor
            ),
            
            // MARK: Contact Separator
            
            contactSeparator.topAnchor.constraint(
                equalTo: phoneLabel.bottomAnchor,
                constant: 24
            ),
            
            contactSeparator.leadingAnchor.constraint(
                equalTo: contactCard.leadingAnchor,
                constant: 28
            ),
            
            contactSeparator.trailingAnchor.constraint(
                equalTo: contactCard.trailingAnchor,
                constant: -28
            ),
            
            contactSeparator.heightAnchor.constraint(
                equalToConstant: 1
            ),
            
            // MARK: Website Icon
            
            websiteIconView.topAnchor.constraint(
                equalTo: contactSeparator.bottomAnchor,
                constant: 24
            ),
            
            websiteIconView.leadingAnchor.constraint(
                equalTo: phoneIconView.leadingAnchor
            ),
            
            websiteIconView.widthAnchor.constraint(
                equalToConstant: 30
            ),
            
            websiteIconView.heightAnchor.constraint(
                equalToConstant: 30
            ),
            
            // MARK: Website Title
            
            websiteTitleLabel.topAnchor.constraint(
                equalTo: websiteIconView.topAnchor
            ),
            
            websiteTitleLabel.leadingAnchor.constraint(
                equalTo: phoneTitleLabel.leadingAnchor
            ),
            
            websiteTitleLabel.trailingAnchor.constraint(
                equalTo: phoneTitleLabel.trailingAnchor
            ),
            
            // MARK: Website
            
            websiteLabel.topAnchor.constraint(
                equalTo: websiteTitleLabel.bottomAnchor,
                constant: 4
            ),
            
            websiteLabel.leadingAnchor.constraint(
                equalTo: websiteTitleLabel.leadingAnchor
            ),
            
            websiteLabel.trailingAnchor.constraint(
                equalTo: websiteTitleLabel.trailingAnchor
            ),
            
            websiteLabel.bottomAnchor.constraint(
                equalTo: contactCard.bottomAnchor,
                constant: -24
            ),
            
            // MARK: Location
            
            locationTitleLabel.topAnchor.constraint(
                equalTo: contactCard.bottomAnchor,
                constant: 56
            ),
            
            locationTitleLabel.leadingAnchor.constraint(
                equalTo: detailsCard.leadingAnchor
            ),
            
            locationTitleLabel.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor
            ),
            
            // MARK: Map
            
            mapView.topAnchor.constraint(
                equalTo: locationTitleLabel.bottomAnchor,
                constant: 20
            ),
            
            mapView.leadingAnchor.constraint(
                equalTo: detailsCard.leadingAnchor
            ),
            
            mapView.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor
            ),
            
            mapView.heightAnchor.constraint(
                equalToConstant: 200
            ),
            
            // MARK: Directions
            
            directionsButton.trailingAnchor.constraint(
                equalTo: mapView.trailingAnchor,
                constant: -16
            ),
            
            directionsButton.bottomAnchor.constraint(
                equalTo: mapView.bottomAnchor,
                constant: -16
            ),
            
            directionsButton.heightAnchor.constraint(
                equalToConstant: 44
            ),
            
            // MARK: Reviews Title
            
            reviewsTitleLabel.topAnchor.constraint(
                equalTo: mapView.bottomAnchor,
                constant: 56
            ),
            
            reviewsTitleLabel.leadingAnchor.constraint(
                equalTo: detailsCard.leadingAnchor
            ),
            
            reviewsTitleLabel.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor
            ),
            
            // MARK: Reviews Stack
            
            reviewsStackView.topAnchor.constraint(
                equalTo: reviewsTitleLabel.bottomAnchor,
                constant: 20
            ),
            
            reviewsStackView.leadingAnchor.constraint(
                equalTo: detailsCard.leadingAnchor
            ),
            
            reviewsStackView.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor
            ),
            
            // MARK: See All Reviews
            
            seeAllReviewsButton.topAnchor.constraint(
                equalTo: reviewsStackView.bottomAnchor,
                constant: 16
            ),
            
            seeAllReviewsButton.leadingAnchor.constraint(
                equalTo: detailsCard.leadingAnchor
            ),
            
            seeAllReviewsButton.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor
            ),
            
            // MARK: Write Review
            
            writeReviewButton.leadingAnchor.constraint(
                equalTo: detailsCard.leadingAnchor
            ),
            
            writeReviewButton.trailingAnchor.constraint(
                equalTo: detailsCard.trailingAnchor
            ),
            
            writeReviewButton.heightAnchor.constraint(
                equalToConstant: 56
            ),
            
            writeReviewButton.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -40
            )
        ])
        
        seeAllReviewsHeightConstraint =
            seeAllReviewsButton.heightAnchor.constraint(
                equalToConstant: 0
            )
        
        seeAllReviewsHeightConstraint.isActive = true
        
        writeReviewTopConstraint =
            writeReviewButton.topAnchor.constraint(
                equalTo: seeAllReviewsButton.bottomAnchor,
                constant: 0
            )
        
        writeReviewTopConstraint.isActive = true
    }
    
    // MARK: - Configure
    
    override func configure() {
        super.configure()
        
        view.backgroundColor = UIColor(
            named: "bgColor"
        )
        
        scrollView.showsVerticalScrollIndicator = false
        scrollView.contentInsetAdjustmentBehavior = .never
        scrollView.delegate = self
        
        // MARK: Hero
        
        heroImageView.contentMode = .scaleAspectFill
        heroImageView.clipsToBounds = true
        
        navigationBarView.backgroundColor = .clear
        navigationBarView.layer.zPosition = 100
        
        // MARK: Buttons
        
        configureCircleButton(
            backButton,
            imageName: "arrow.left",
            action: #selector(backTapped)
        )
        
        configureCircleButton(
            shareButton,
            imageName: "square.and.arrow.up",
            action: #selector(shareTapped)
        )
        
        configureCircleButton(
            favoriteButton,
            imageName: "heart",
            action: #selector(favoriteTapped)
        )
        
        // MARK: Header Card
        
        headerCard.backgroundColor = UIColor(
            named: "whiteColor"
        )
        
        headerCard.layer.cornerRadius = 16
        
        headerCard.layer.borderWidth = 1
        
        headerCard.layer.borderColor = UIColor(
            named: "surface-container"
        )?.cgColor
        
        titleLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 34
            )
        
        titleLabel.textColor = UIColor(
            named: "on-surface"
        )
        
        titleLabel.numberOfLines = 0
        
        ratingImageView.image = UIImage(
            systemName: "star.fill"
        )
        
        ratingImageView.tintColor = UIColor(
            named: "primary"
        )
        
        ratingLabel.font =
            Resources.Fonts.Inter.medium(
                size: 15
            )
        
        ratingLabel.textColor = UIColor(
            named: "on-surface"
        )
        
        reviewsLabel.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )
        
        reviewsLabel.textColor = UIColor(
            named: "secondary"
        )
        
        separatorView1.backgroundColor = UIColor(
            named: "surface-container"
        )
        
        separatorView1.layer.cornerRadius = 2.5
        
        restaurantIconView.image = UIImage(
            systemName: "fork.knife"
        )
        
        restaurantIconView.tintColor = UIColor(
            named: "secondary"
        )
        
        categoryLabel.font =
            Resources.Fonts.Inter.medium(
                size: 15
            )
        
        categoryLabel.textColor = UIColor(
            named: "secondary"
        )
        
        separatorView2.backgroundColor = UIColor(
            named: "surface-container"
        )
        
        separatorView2.layer.cornerRadius = 2.5
        
        descriptionLabel.font =
            Resources.Fonts.Inter.regular(
                size: 17
            )
        
        descriptionLabel.textColor = UIColor(
            named: "on-surface-variant"
        )
        
        descriptionLabel.numberOfLines = 0
        
        // MARK: Details Card
        
        detailsCard.backgroundColor = UIColor(
            named: "whiteColor"
        )
        
        detailsCard.layer.borderColor = UIColor(
            named: "surface-container"
        )?.cgColor
        
        detailsCard.layer.borderWidth = 1
        detailsCard.layer.cornerRadius = 12
        
        configureIcon(
            addressIconView,
            name: "location"
        )
        
        configureIcon(
            hoursIconView,
            name: "clock"
        )
        
        addressTitleLabel.font =
            Resources.Fonts.Inter.medium(
                size: 13
            )
        
        addressTitleLabel.text =
            "common_address".localized
        
        addressTitleLabel.textColor = UIColor(
            named: "on-surface"
        )
        
        addressLabel.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )
        
        addressLabel.textColor = UIColor(
            named: "secondary"
        )
        
        addressLabel.numberOfLines = 0
        addressLabel.isUserInteractionEnabled = true

        addressLabel.addGestureRecognizer(
            UITapGestureRecognizer(
                target: self,
                action: #selector(addressTapped)
            )
        )
        
        detailsSeparator.backgroundColor = UIColor(
            named: "surface-container"
        )
        
        hoursTitleLabel.font =
            Resources.Fonts.Inter.medium(
                size: 13
            )
        
        hoursTitleLabel.text =
            "common_opening_hours".localized
        
        hoursTitleLabel.textColor = UIColor(
            named: "on-surface"
        )
        
        hoursLabel.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )
        
        hoursLabel.textColor = UIColor(
            named: "secondary"
        )
        
        // MARK: Contact Card
        
        contactCard.backgroundColor = UIColor(
            named: "whiteColor"
        )
        
        contactCard.layer.borderColor = UIColor(
            named: "surface-container"
        )?.cgColor
        
        contactCard.layer.borderWidth = 1
        contactCard.layer.cornerRadius = 12
        
        configureIcon(
            phoneIconView,
            name: "phone.fill"
        )
        
        configureIcon(
            websiteIconView,
            name: "globe"
        )
        
        contactSeparator.backgroundColor = UIColor(
            named: "surface-container"
        )
        
        phoneTitleLabel.font =
            Resources.Fonts.Inter.medium(
                size: 13
            )
        
        phoneTitleLabel.text =
            "detail_phone".localized
        
        phoneTitleLabel.textColor = UIColor(
            named: "on-surface-variant"
        )
        
        phoneLabel.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )
        
        phoneLabel.textColor = UIColor(
            named: "secondary"
        )
        phoneLabel.isUserInteractionEnabled = true

        phoneLabel.addGestureRecognizer(
            UITapGestureRecognizer(
                target: self,
                action: #selector(phoneTapped)
            )
        )
        
        websiteTitleLabel.text =
            "detail_website".localized
        
        websiteTitleLabel.font =
            Resources.Fonts.Inter.medium(
                size: 13
            )
        
        websiteTitleLabel.textColor = UIColor(
            named: "on-surface-variant"
        )
        
        websiteLabel.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )

        websiteLabel.textColor = UIColor(
            named: "primary"
        )

        websiteLabel.isUserInteractionEnabled = true

        websiteLabel.addGestureRecognizer(
            UITapGestureRecognizer(
                target: self,
                action: #selector(websiteTapped)
            )
        )
        
        // MARK: Location
        
        locationTitleLabel.text =
            "detail_location".localized
        
        locationTitleLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 22
            )
        
        locationTitleLabel.textColor = UIColor(
            named: "secondary"
        )
        
        mapView.layer.cornerRadius = 12
        mapView.clipsToBounds = true
        
        directionsButton.backgroundColor = UIColor(
            named: "surface-container"
        )
        
        directionsButton.layer.cornerRadius = 22
        
        directionsButton.setImage(
            UIImage(
                systemName:
                    "arrow.triangle.turn.up.right.diamond.fill"
            ),
            for: .normal
        )
        
        directionsButton.setTitle(
            "  \("detail_get_directions".localized)",
            for: .normal
        )
        
        directionsButton.setTitleColor(
            UIColor(
                named: "on-surface"
            ),
            for: .normal
        )
        
        directionsButton.titleLabel?.font =
            Resources.Fonts.Inter.medium(
                size: 13
            )
        
        directionsButton.addTarget(
            self,
            action: #selector(directionsTapped),
            for: .touchUpInside
        )
        
        // MARK: Reviews
        
        reviewsTitleLabel.text =
            "detail_reviews".localized
        
        reviewsTitleLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 22
            )
        
        reviewsTitleLabel.textColor = UIColor(
            named: "secondary"
        )
        
        reviewsStackView.axis = .vertical
        reviewsStackView.spacing = 16
        reviewsStackView.alignment = .fill
        reviewsStackView.distribution = .fill
        
        // MARK: See All Reviews
        
        seeAllReviewsButton.backgroundColor = UIColor(
            named: "surface-container-highest"
        )
        
        seeAllReviewsButton.layer.cornerRadius = 14
        
        seeAllReviewsButton.setTitle(
            "detail_see_all_reviews".localized,
            for: .normal
        )
        
        seeAllReviewsButton.setTitleColor(
            UIColor(
                named: "primary"
            ),
            for: .normal
        )
        
        seeAllReviewsButton.titleLabel?.font =
            Resources.Fonts.Inter.semiBold(
                size: 16
            )
        
        seeAllReviewsButton.addTarget(
            self,
            action: #selector(seeAllReviewsTapped),
            for: .touchUpInside
        )
        
        seeAllReviewsButton.isHidden = true
        
        // MARK: Write Review
        
        writeReviewButton.backgroundColor = UIColor(
            named: "primary"
        )
        
        writeReviewButton.layer.cornerRadius = 14
        
        writeReviewButton.setImage(
            UIImage(
                systemName: "star.fill"
            ),
            for: .normal
        )
        
        writeReviewButton.setTitle(
            "  \("detail_write_review".localized)",
            for: .normal
        )
        
        writeReviewButton.setTitleColor(
            UIColor.white,
            for: .normal
        )
        
        writeReviewButton.tintColor = .white
        
        writeReviewButton.titleLabel?.font =
            Resources.Fonts.Inter.semiBold(
                size: 17
            )
        
        writeReviewButton.addTarget(
            self,
            action: #selector(writeReviewTapped),
            for: .touchUpInside
        )
    }
}

// MARK: - Data

private extension RestaurantDetailController {
    
    func configureRestaurant() {
        
        titleLabel.text = restaurant.name
        
        ratingLabel.text = restaurant.rating
        
        reviewsLabel.text =
            String(
                format: "detail_reviews_count".localized,
                0
            )
        
        categoryLabel.text =
            localizedCategory(
                restaurant.category
            )
        
        descriptionLabel.text = restaurant.description
        
        addressLabel.text = restaurant.address
        
        hoursTitleLabel.text =
            "detail_opening_hours".localized
        if let opening = restaurant.openingTime,
           let closing = restaurant.closingTime {
            
            let formattedOpening = String(opening.prefix(5))
            let formattedClosing = String(closing.prefix(5))
            
            hoursLabel.text =
                String(
                    format: "detail_mon_sun_hours".localized,
                    formattedOpening,
                    formattedClosing
                )
            
        } else {
            
            hoursLabel.text =
                "detail_opening_hours_unavailable".localized
        }
        
        phoneLabel.text = restaurant.phone
        
        websiteLabel.text = restaurant.website
        
        loadRestaurantImage()
    }
    
    func localizedCategory(_ category: String) -> String {
        
        let key = category
            .lowercased()
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: " ", with: "_")
        
        return "category.\(key)".localized
    }
    
    // MARK: Configure Reviews
    
    func configureReviews() {
        
        reviewsStackView.arrangedSubviews.forEach {
            reviewsStackView.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        
        // MARK: Real Review Count
        
        reviewsLabel.text =
            formattedReviewsCount(
                reviews.count
            )
        
        // MARK: See All Button
        
        let shouldShowSeeAll =
            reviews.count > 5
        
        seeAllReviewsButton.isHidden =
            !shouldShowSeeAll
        
        seeAllReviewsHeightConstraint.constant =
            shouldShowSeeAll ? 48 : 0
        
        writeReviewTopConstraint.constant =
            shouldShowSeeAll ? 12 : 0
        
        // MARK: Empty
        
        if reviews.isEmpty {
            
            let emptyCard = UIView()
            
            emptyCard.backgroundColor = UIColor(
                named: "surface-container"
            )
            
            emptyCard.layer.cornerRadius = 12
            
            let emptyTitleLabel = UILabel()
            let emptyDescriptionLabel = UILabel()
            
            emptyTitleLabel.translatesAutoresizingMaskIntoConstraints = false
            emptyDescriptionLabel.translatesAutoresizingMaskIntoConstraints = false
            
            emptyCard.addSubview(emptyTitleLabel)
            emptyCard.addSubview(emptyDescriptionLabel)
            
            emptyTitleLabel.text =
                "detail_share_experience".localized
            
            emptyTitleLabel.font =
                Resources.Fonts.Inter.semiBold(
                    size: 18
                )
            
            emptyTitleLabel.textColor = UIColor(
                named: "on-surface"
            )
            
            emptyTitleLabel.textAlignment = .center
            
            emptyDescriptionLabel.text =
                "detail_first_review".localized
            
            emptyDescriptionLabel.font =
                Resources.Fonts.Inter.regular(
                    size: 16
                )
            
            emptyDescriptionLabel.textColor = UIColor(
                named: "secondary"
            )
            
            emptyDescriptionLabel.numberOfLines = 0
            emptyDescriptionLabel.textAlignment = .center
            
            NSLayoutConstraint.activate([
                
                emptyTitleLabel.topAnchor.constraint(
                    equalTo: emptyCard.topAnchor,
                    constant: 28
                ),
                
                emptyTitleLabel.leadingAnchor.constraint(
                    equalTo: emptyCard.leadingAnchor,
                    constant: 20
                ),
                
                emptyTitleLabel.trailingAnchor.constraint(
                    equalTo: emptyCard.trailingAnchor,
                    constant: -20
                ),
                
                emptyDescriptionLabel.topAnchor.constraint(
                    equalTo: emptyTitleLabel.bottomAnchor,
                    constant: 6
                ),
                
                emptyDescriptionLabel.leadingAnchor.constraint(
                    equalTo: emptyCard.leadingAnchor,
                    constant: 20
                ),
                
                emptyDescriptionLabel.trailingAnchor.constraint(
                    equalTo: emptyCard.trailingAnchor,
                    constant: -20
                ),
                
                emptyDescriptionLabel.bottomAnchor.constraint(
                    equalTo: emptyCard.bottomAnchor,
                    constant: -28
                )
            ])
            
            reviewsStackView.addArrangedSubview(
                emptyCard
            )
            
            return
        }
        
        // MARK: Order Reviews
        
        let orderedReviews =
            orderedReviews()
        
        // Максимум 5:
        // 1 current user + 4 other users
        
        let visibleReviews =
            Array(
                orderedReviews.prefix(5)
            )
        
        for review in visibleReviews {
            
            let isCurrentUser =
                isCurrentUserReview(review)
            
            let card =
                makeReviewCard(
                    review: review,
                    isCurrentUser: isCurrentUser
                )
            
            reviewsStackView.addArrangedSubview(
                card
            )
        }
    }
    
    // MARK: Review Card
    
    func makeReviewCard(
        review: Review,
        isCurrentUser: Bool
    ) -> UIView {
        
        let card = UIView()
        
        if isCurrentUser {
            
            card.backgroundColor = UIColor(
                named: "whiteColor"
            )
            
            card.layer.borderWidth = 1.5
            
            card.layer.borderColor =
                UIColor(
                    named: "primary"
                )?.cgColor
            
        } else {
            
            card.backgroundColor = UIColor(
                named: "whiteColor"
            )
            
            card.layer.borderWidth = 1
            
            card.layer.borderColor =
                UIColor(
                    named: "surface-container"
                )?.cgColor
        }
        
        card.layer.cornerRadius = 14
        
        // MARK: Labels
        
        let usernameLabel = UILabel()
        let ratingLabel = UILabel()
        let textLabel = UILabel()
        
        usernameLabel.translatesAutoresizingMaskIntoConstraints = false
        ratingLabel.translatesAutoresizingMaskIntoConstraints = false
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        
        card.addSubview(usernameLabel)
        card.addSubview(ratingLabel)
        card.addSubview(textLabel)
        
        usernameLabel.text =
            review.username
        
        usernameLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 16
            )
        
        usernameLabel.textColor =
            UIColor(
                named: "on-surface"
            )
        
        usernameLabel.numberOfLines = 1
        
        ratingLabel.text =
            String(
                repeating: "★",
                count: review.rating
            )
        
        ratingLabel.font =
            Resources.Fonts.Inter.medium(
                size: 14
            )
        
        ratingLabel.textColor =
            UIColor(
                named: "primary"
            )
        
        textLabel.text =
            review.text
        
        textLabel.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )
        
        textLabel.textColor =
            UIColor(
                named: "on-surface-variant"
            )
        
        textLabel.numberOfLines = 0
        
        // MARK: Edit Button
        
        var editButton: UIButton?
        
        if isCurrentUser {
            
            let button = UIButton(type: .system)
            
            button.translatesAutoresizingMaskIntoConstraints = false
            
            button.setImage(
                UIImage(
                    systemName: "pencil"
                ),
                for: .normal
            )
            
            button.setTitle(
                " \("common_edit".localized)",
                for: .normal
            )
            
            button.tintColor =
                UIColor(
                    named: "primary"
                )
            
            button.setTitleColor(
                UIColor(
                    named: "primary"
                ),
                for: .normal
            )
            
            button.titleLabel?.font =
                Resources.Fonts.Inter.medium(
                    size: 14
                )
            
            button.contentHorizontalAlignment =
                .trailing
            
            button.addAction(
                UIAction { [weak self] _ in
                    
                    self?.editReviewTapped(
                        review
                    )
                },
                for: .touchUpInside
            )
            
            card.addSubview(button)
            
            editButton = button
            
            NSLayoutConstraint.activate([
                
                button.centerYAnchor.constraint(
                    equalTo: usernameLabel.centerYAnchor
                ),
                
                button.trailingAnchor.constraint(
                    equalTo: card.trailingAnchor,
                    constant: -20
                ),
                
                button.leadingAnchor.constraint(
                    greaterThanOrEqualTo: usernameLabel.trailingAnchor,
                    constant: 12
                )
            ])
        }
        
        // MARK: Constraints
        
        if let editButton {
            
            NSLayoutConstraint.activate([
                
                usernameLabel.topAnchor.constraint(
                    equalTo: card.topAnchor,
                    constant: 20
                ),
                
                usernameLabel.leadingAnchor.constraint(
                    equalTo: card.leadingAnchor,
                    constant: 20
                ),
                
                usernameLabel.trailingAnchor.constraint(
                    equalTo: editButton.leadingAnchor,
                    constant: -12
                ),
                
                ratingLabel.topAnchor.constraint(
                    equalTo: usernameLabel.bottomAnchor,
                    constant: 6
                ),
                
                ratingLabel.leadingAnchor.constraint(
                    equalTo: usernameLabel.leadingAnchor
                ),
                
                textLabel.topAnchor.constraint(
                    equalTo: ratingLabel.bottomAnchor,
                    constant: 12
                ),
                
                textLabel.leadingAnchor.constraint(
                    equalTo: usernameLabel.leadingAnchor
                ),
                
                textLabel.trailingAnchor.constraint(
                    equalTo: card.trailingAnchor,
                    constant: -20
                ),
                
                textLabel.bottomAnchor.constraint(
                    equalTo: card.bottomAnchor,
                    constant: -20
                )
            ])
            
        } else {
            
            NSLayoutConstraint.activate([
                
                usernameLabel.topAnchor.constraint(
                    equalTo: card.topAnchor,
                    constant: 20
                ),
                
                usernameLabel.leadingAnchor.constraint(
                    equalTo: card.leadingAnchor,
                    constant: 20
                ),
                
                usernameLabel.trailingAnchor.constraint(
                    equalTo: card.trailingAnchor,
                    constant: -20
                ),
                
                ratingLabel.topAnchor.constraint(
                    equalTo: usernameLabel.bottomAnchor,
                    constant: 6
                ),
                
                ratingLabel.leadingAnchor.constraint(
                    equalTo: usernameLabel.leadingAnchor
                ),
                
                textLabel.topAnchor.constraint(
                    equalTo: ratingLabel.bottomAnchor,
                    constant: 12
                ),
                
                textLabel.leadingAnchor.constraint(
                    equalTo: usernameLabel.leadingAnchor
                ),
                
                textLabel.trailingAnchor.constraint(
                    equalTo: card.trailingAnchor,
                    constant: -20
                ),
                
                textLabel.bottomAnchor.constraint(
                    equalTo: card.bottomAnchor,
                    constant: -20
                )
            ])
        }
        
        return card
    }
    
    // MARK: Order
    
    func orderedReviews() -> [Review] {
        
        guard let currentUserReview =
                reviews.first(
                    where: {
                        isCurrentUserReview($0)
                    }
                )
        else {
            return reviews
        }
        
        let otherReviews =
            reviews.filter {
                !isCurrentUserReview($0)
            }
        
        return [
            currentUserReview
        ] + otherReviews
    }
    
    // MARK: Current User
    
    func isCurrentUserReview(
        _ review: Review
    ) -> Bool {
        
        let currentUserID =
            UserDefaults.standard.integer(
                forKey: "userID"
            )
        
        if currentUserID != 0 {
            
            return review.user ==
                currentUserID
        }
        
        if let username =
            UserDefaults.standard.string(
                forKey: "username"
            ) {
            
            return review.username ==
                username
        }
        
        return false
    }
    
    // MARK: Review Count
    
    func formattedReviewsCount(
        _ count: Int
    ) -> String {
        
        if count < 1000 {
            
            return String(
                format: "detail_reviews_count".localized,
                count
            )
        }
        
        let value =
            Double(count) / 1000.0
        
        if value >= 10 {
            
            return String(
                format: "detail_reviews_count_k".localized,
                String(format: "%.0f", value)
            )
        }
        
        return String(
            format: "detail_reviews_count_k".localized,
            String(format: "%.1f", value)
        )
    }
    
    // MARK: Restaurant Image
    
    func loadRestaurantImage() {
        
        guard let url =
                restaurant.imageURL
        else {
            return
        }
        
        URLSession.shared.dataTask(
            with: url
        ) { [weak self] data, _, error in
            
            if let error {
                
                print(
                    "❌ Detail image error:",
                    error
                )
                
                return
            }
            
            guard
                let data,
                let image = UIImage(
                    data: data
                )
            else {
                return
            }
            
            DispatchQueue.main.async {
                
                self?.heroImageView.image =
                    image
            }
            
        }.resume()
    }
    
    // MARK: Load Reviews
    
    func loadReviews() {
        
        Task { [weak self] in
            
            guard let self else {
                return
            }
            
            do {
                
                let fetchedReviews =
                    try await networkService.fetchReviews(
                        restaurantID: restaurant.id
                    )
                
                await MainActor.run {
                    
                    self.reviews =
                        fetchedReviews
                    
                    self.configureReviews()
                }
                
            } catch {
                
                print(
                    "❌ Failed to load reviews:",
                    error
                )
            }
        }
    }
}

// MARK: - Map

private extension RestaurantDetailController {
    
    func configureMap() {
        
        let coordinate =
            CLLocationCoordinate2D(
                latitude: restaurant.latitude,
                longitude: restaurant.longitude
            )
        
        let region =
            MKCoordinateRegion(
                center: coordinate,
                latitudinalMeters: 1200,
                longitudinalMeters: 1200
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
        
        mapView.addAnnotation(
            annotation
        )
    }
}

// MARK: - Actions

private extension RestaurantDetailController {
    
    // MARK: Circle Button
    
    func configureCircleButton(
        _ button: UIButton,
        imageName: String,
        action: Selector
    ) {
        
        button.layer.cornerRadius = 20
        
        button.setImage(
            UIImage(
                systemName: imageName
            ),
            for: .normal
        )
        
        button.backgroundColor =
            UIColor(
                named: "whiteColor"
            )
        
        button.setTitleColor(
            UIColor(
                named: "secondary"
            ),
            for: .normal
        )
        
        button.tintColor =
            UIColor(
                named: "secondary"
            )
        
        button.addTarget(
            self,
            action: action,
            for: .touchUpInside
        )
    }
    
    // MARK: Icon
    
    func configureIcon(
        _ imageView: UIImageView,
        name: String
    ) {
        
        imageView.image =
            UIImage(
                systemName: name
            )
        
        imageView.tintColor =
            UIColor(
                named: "primary"
            )
        
        imageView.contentMode =
            .scaleAspectFit
    }
    
    // MARK: Back
    
    @objc
    func backTapped() {
        
        navigationController?.popViewController(
            animated: true
        )
    }
    
    // MARK: Share
    
    @objc
    func shareTapped() {
        
        let text =
            "\(restaurant.name)\n\(restaurant.address)"
        
        let activityController =
            UIActivityViewController(
                activityItems: [text],
                applicationActivities: nil
            )
        
        present(
            activityController,
            animated: true
        )
    }
    
    // MARK: Favorite
    
    @objc
    func favoriteTapped() {
        
    
    }
    
    // MARK: Address

    @objc
    func addressTapped() {
        
        guard
            !restaurant.address.isEmpty
        else {
            return
        }
        
        let coordinate =
            CLLocationCoordinate2D(
                latitude: restaurant.latitude,
                longitude: restaurant.longitude
            )
        
        let mapItem =
            MKMapItem(
                placemark: MKPlacemark(
                    coordinate: coordinate
                )
            )
        
        mapItem.name =
            restaurant.name
        
        mapItem.openInMaps(
            launchOptions: [
                MKLaunchOptionsDirectionsModeKey:
                    MKLaunchOptionsDirectionsModeDriving
            ]
        )
    }

    // MARK: Phone

    @objc
    func phoneTapped() {
        
        guard !restaurant.phone.isEmpty else {
            return
        }
        
        let cleanedPhone =
            restaurant.phone
                .components(
                    separatedBy: CharacterSet(
                        charactersIn: "0123456789+"
                    )
                    .inverted
                )
                .joined()
        
        guard
            let url = URL(
                string: "tel://\(cleanedPhone)"
            ),
            UIApplication.shared.canOpenURL(url)
        else {
            return
        }
        
        UIApplication.shared.open(url)
    }

    // MARK: Website

    @objc
    func websiteTapped() {
        
        guard !restaurant.website.isEmpty else {
            return
        }
        
        var urlString =
            restaurant.website.trimmingCharacters(
                in: .whitespacesAndNewlines
            )
        
        if !urlString.hasPrefix("http://") &&
           !urlString.hasPrefix("https://") {
            
            urlString =
                "https://" + urlString
        }
        
        guard let url = URL(
            string: urlString
        ) else {
            return
        }
        
        UIApplication.shared.open(url)
    }
    
    // MARK: Directions
    
    @objc
    func directionsTapped() {
        
        let coordinate =
            CLLocationCoordinate2D(
                latitude: restaurant.latitude,
                longitude: restaurant.longitude
            )
        
        let mapItem =
            MKMapItem(
                placemark: MKPlacemark(
                    coordinate: coordinate
                )
            )
        
        mapItem.name =
            restaurant.name
        
        mapItem.openInMaps(
            launchOptions: [
                MKLaunchOptionsDirectionsModeKey:
                    MKLaunchOptionsDirectionsModeDriving
            ]
        )
    }
    
    // MARK: See All Reviews
    
    @objc
    func seeAllReviewsTapped() {
        
        let controller =
            AllReviewsController(
                restaurant: restaurant
            )
        
        navigationController?.pushViewController(
            controller,
            animated: true
        )
    }
    
    // MARK: Write Review
    
    @objc
    func writeReviewTapped() {
        
        // Проверяем, есть ли уже отзыв текущего пользователя
        guard let currentUserReview = reviews.first(
            where: {
                isCurrentUserReview($0)
            }
        ) else {
            
            // Отзыва ещё нет → создаём новый
            let controller =
                WriteReviewController(
                    restaurant: restaurant
                )
            
            controller.onReviewChanged =
                { [weak self] in
                    
                    self?.loadReviews()
                }
            
            controller.modalPresentationStyle =
                .popover
            
            present(
                controller,
                animated: true
            )
            
            return
        }
        
        // Отзыв уже существует → предлагаем редактировать
        let alert =
            UIAlertController(
                title: "Review already exists",
                message: "You have already reviewed this restaurant. Would you like to edit your review?",
                preferredStyle: .alert
            )
        
        // Edit
        let editAction =
            UIAlertAction(
                title: "Edit Review",
                style: .default
            ) { [weak self] _ in
                
                guard let self else {
                    return
                }
                
                let controller =
                    EditReviewController(
                        restaurant: self.restaurant,
                        review: currentUserReview
                    )
                
                controller.onReviewChanged =
                    { [weak self] in
                        
                        self?.loadReviews()
                    }
                
                controller.modalPresentationStyle =
                    .popover
                
                self.present(
                    controller,
                    animated: true
                )
            }
        
        // Cancel
        let cancelAction =
            UIAlertAction(
                title: "Cancel",
                style: .cancel
            )
        
        alert.addAction(editAction)
        alert.addAction(cancelAction)
        
        present(
            alert,
            animated: true
        )
    }
    
    // MARK: Edit Review
    
    func editReviewTapped(
        _ review: Review
    ) {
        
        let controller =
            EditReviewController(
                restaurant: restaurant,
                review: review
            )
        
        controller.onReviewChanged =
            { [weak self] in
                
                self?.loadReviews()
            }
        
        controller.modalPresentationStyle =
            .popover
        
        present(
            controller,
            animated: true
        )
    }
}

// MARK: - Scroll

extension RestaurantDetailController:
    UIScrollViewDelegate {
    
    func scrollViewDidScroll(
        _ scrollView: UIScrollView
    ) {
        
        let offset =
            scrollView.contentOffset.y
        
        let threshold: CGFloat = 150
        
        let alpha =
            min(
                max(
                    offset / threshold,
                    0
                ),
                1
            )
        
        navigationBarView.backgroundColor =
            UIColor(
                named: "surface-container"
            )?.withAlphaComponent(
                alpha
            )
    }
}
