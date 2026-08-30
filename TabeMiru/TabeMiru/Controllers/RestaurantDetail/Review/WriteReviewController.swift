//
//  ReviewsController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 18/08/26.
//

import UIKit

final class WriteReviewController: BaseController {
    
    // MARK: - Properties
    
    private let restaurant: Restaurant
    private let networkService = NetworkService()
    
    private var selectedRating = 0
    
    var onReviewChanged: (() -> Void)?
    
    private let placeholderText =
        "What dishes did you love? How was the service?"
    
    
    // MARK: - Views
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    
    // MARK: Header
    
    private let headerView = UIView()
    private let closeButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    
    
    // MARK: Restaurant
    
    private let restaurantView = UIView()
    private let restaurantImageView = UIImageView()
    private let restaurantNameLabel = UILabel()
    private let restaurantCategoryLabel = UILabel()
    private let restaurantSeparator = UIView()
    
    
    // MARK: Rating
    
    private let ratingView = UIView()
    private let ratingTitleLabel = UILabel()
    private let starsStackView = UIStackView()
    
    private var starButtons: [UIButton] = []
    
    
    // MARK: Experience
    
    private let experienceView = UIView()
    private let experienceTitleLabel = UILabel()
    private let experienceTextView = UITextView()
    
    
    // MARK: Bottom
    
    private let bottomActionView = UIView()
    private let postReviewButton = UIButton(type: .system)
    
    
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
        configureStars()
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.setNavigationBarHidden(
            true,
            animated: false
        )
    }
    
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        navigationController?.setNavigationBarHidden(
            false,
            animated: false
        )
    }
    
    
    // MARK: - Add Views
    
    override func addViews() {
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        // Header
        
        view.addSubview(headerView)
        
        headerView.addSubview(closeButton)
        headerView.addSubview(titleLabel)
        
        
        // Restaurant
        
        contentView.addSubview(restaurantView)
        
        restaurantView.addSubview(restaurantImageView)
        restaurantView.addSubview(restaurantNameLabel)
        restaurantView.addSubview(restaurantCategoryLabel)
        restaurantView.addSubview(restaurantSeparator)
        
        
        // Rating
        
        contentView.addSubview(ratingView)
        
        ratingView.addSubview(ratingTitleLabel)
        ratingView.addSubview(starsStackView)
        
        
        // Experience
        
        contentView.addSubview(experienceView)
        
        experienceView.addSubview(experienceTitleLabel)
        experienceView.addSubview(experienceTextView)
        
        
        // Bottom
        
        view.addSubview(bottomActionView)
        
        bottomActionView.addSubview(postReviewButton)
    }
    
    
    // MARK: - Layout
    
    override func layoutViews() {
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        headerView.translatesAutoresizingMaskIntoConstraints = false
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        restaurantView.translatesAutoresizingMaskIntoConstraints = false
        restaurantImageView.translatesAutoresizingMaskIntoConstraints = false
        restaurantNameLabel.translatesAutoresizingMaskIntoConstraints = false
        restaurantCategoryLabel.translatesAutoresizingMaskIntoConstraints = false
        restaurantSeparator.translatesAutoresizingMaskIntoConstraints = false
        
        ratingView.translatesAutoresizingMaskIntoConstraints = false
        ratingTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        starsStackView.translatesAutoresizingMaskIntoConstraints = false
        
        experienceView.translatesAutoresizingMaskIntoConstraints = false
        experienceTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        experienceTextView.translatesAutoresizingMaskIntoConstraints = false
        
        bottomActionView.translatesAutoresizingMaskIntoConstraints = false
        postReviewButton.translatesAutoresizingMaskIntoConstraints = false
        
        
        NSLayoutConstraint.activate([
            
            // MARK: Header
            
            headerView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            
            headerView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            
            headerView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            
            headerView.heightAnchor.constraint(
                equalToConstant: 64
            ),
            
            
            // MARK: ScrollView
            
            scrollView.topAnchor.constraint(
                equalTo: headerView.bottomAnchor
            ),
            
            scrollView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            
            scrollView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            
            scrollView.bottomAnchor.constraint(
                equalTo: bottomActionView.topAnchor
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
            
            
            // MARK: Close
            
            closeButton.leadingAnchor.constraint(
                equalTo: headerView.leadingAnchor,
                constant: 20
            ),
            
            closeButton.centerYAnchor.constraint(
                equalTo: headerView.centerYAnchor
            ),
            
            closeButton.widthAnchor.constraint(
                equalToConstant: 40
            ),
            
            closeButton.heightAnchor.constraint(
                equalToConstant: 40
            ),
            
            
            // MARK: Title
            
            titleLabel.centerXAnchor.constraint(
                equalTo: headerView.centerXAnchor
            ),
            
            titleLabel.centerYAnchor.constraint(
                equalTo: headerView.centerYAnchor
            ),
            
            
            // MARK: Restaurant
            
            restaurantView.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 16
            ),
            
            restaurantView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 20
            ),
            
            restaurantView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -20
            ),
            
            
            restaurantImageView.topAnchor.constraint(
                equalTo: restaurantView.topAnchor
            ),
            
            restaurantImageView.leadingAnchor.constraint(
                equalTo: restaurantView.leadingAnchor
            ),
            
            restaurantImageView.widthAnchor.constraint(
                equalToConstant: 64
            ),
            
            restaurantImageView.heightAnchor.constraint(
                equalToConstant: 64
            ),
            
            
            restaurantNameLabel.topAnchor.constraint(
                equalTo: restaurantImageView.topAnchor,
                constant: 6
            ),
            
            restaurantNameLabel.leadingAnchor.constraint(
                equalTo: restaurantImageView.trailingAnchor,
                constant: 16
            ),
            
            restaurantNameLabel.trailingAnchor.constraint(
                equalTo: restaurantView.trailingAnchor
            ),
            
            
            restaurantCategoryLabel.topAnchor.constraint(
                equalTo: restaurantNameLabel.bottomAnchor,
                constant: 2
            ),
            
            restaurantCategoryLabel.leadingAnchor.constraint(
                equalTo: restaurantNameLabel.leadingAnchor
            ),
            
            restaurantCategoryLabel.trailingAnchor.constraint(
                equalTo: restaurantNameLabel.trailingAnchor
            ),
            
            
            restaurantSeparator.topAnchor.constraint(
                equalTo: restaurantImageView.bottomAnchor,
                constant: 16
            ),
            
            restaurantSeparator.leadingAnchor.constraint(
                equalTo: restaurantView.leadingAnchor
            ),
            
            restaurantSeparator.trailingAnchor.constraint(
                equalTo: restaurantView.trailingAnchor
            ),
            
            restaurantSeparator.heightAnchor.constraint(
                equalToConstant: 1
            ),
            
            
            // MARK: Rating
            
            ratingView.topAnchor.constraint(
                equalTo: restaurantSeparator.bottomAnchor,
                constant: 24
            ),
            
            ratingView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 20
            ),
            
            ratingView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -20
            ),
            
            
            ratingTitleLabel.topAnchor.constraint(
                equalTo: ratingView.topAnchor
            ),
            
            ratingTitleLabel.centerXAnchor.constraint(
                equalTo: ratingView.centerXAnchor
            ),
            
            
            starsStackView.topAnchor.constraint(
                equalTo: ratingTitleLabel.bottomAnchor,
                constant: 8
            ),
            
            starsStackView.centerXAnchor.constraint(
                equalTo: ratingView.centerXAnchor
            ),
            
            starsStackView.bottomAnchor.constraint(
                equalTo: ratingView.bottomAnchor
            ),
            
            
            // MARK: Experience
            
            experienceView.topAnchor.constraint(
                equalTo: ratingView.bottomAnchor,
                constant: 40
            ),
            
            experienceView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 20
            ),
            
            experienceView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -20
            ),
            
            experienceView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -32
            ),
            
            
            experienceTitleLabel.topAnchor.constraint(
                equalTo: experienceView.topAnchor
            ),
            
            experienceTitleLabel.leadingAnchor.constraint(
                equalTo: experienceView.leadingAnchor
            ),
            
            experienceTitleLabel.trailingAnchor.constraint(
                equalTo: experienceView.trailingAnchor
            ),
            
            
            experienceTextView.topAnchor.constraint(
                equalTo: experienceTitleLabel.bottomAnchor,
                constant: 8
            ),
            
            experienceTextView.leadingAnchor.constraint(
                equalTo: experienceView.leadingAnchor
            ),
            
            experienceTextView.trailingAnchor.constraint(
                equalTo: experienceView.trailingAnchor
            ),
            
            experienceTextView.heightAnchor.constraint(
                equalToConstant: 148
            ),
            
            experienceTextView.bottomAnchor.constraint(
                equalTo: experienceView.bottomAnchor
            ),
            
            
            // MARK: Bottom
            
            bottomActionView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            
            bottomActionView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            
            bottomActionView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            ),
            
            bottomActionView.heightAnchor.constraint(
                equalToConstant: 96
            ),
            
            
            postReviewButton.leadingAnchor.constraint(
                equalTo: bottomActionView.leadingAnchor,
                constant: 20
            ),
            
            postReviewButton.trailingAnchor.constraint(
                equalTo: bottomActionView.trailingAnchor,
                constant: -20
            ),
            
            postReviewButton.topAnchor.constraint(
                equalTo: bottomActionView.topAnchor,
                constant: 12
            ),
            
            postReviewButton.heightAnchor.constraint(
                equalToConstant: 52
            )
        ])
    }
    
    
    // MARK: - Configure
    
    override func configure() {
        
        super.configure()
        
        view.backgroundColor = UIColor(
            named: "surface-container-lowest"
        )
        
        
        // MARK: Scroll
        
        scrollView.showsVerticalScrollIndicator = false
        scrollView.keyboardDismissMode = .interactive
        
        
        // MARK: Header
        
        headerView.backgroundColor = UIColor(
            named: "surface"
        )
        
        closeButton.setImage(
            UIImage(systemName: "xmark"),
            for: .normal
        )
        
        closeButton.tintColor = UIColor(
            named: "on-surface-variant"
        )
        
        closeButton.addTarget(
            self,
            action: #selector(closeTapped),
            for: .touchUpInside
        )
        
        
        titleLabel.text = "Write a Review"
        
        titleLabel.font =
            Resources.Fonts.Manrope.bold(size: 22)
        
        titleLabel.textColor =
            UIColor(named: "primary")
        
        
        // MARK: Restaurant
        
        restaurantImageView.contentMode = .scaleAspectFill
        restaurantImageView.clipsToBounds = true
        restaurantImageView.layer.cornerRadius = 10
        
        restaurantNameLabel.font =
            Resources.Fonts.Inter.semiBold(size: 17)
        
        restaurantNameLabel.textColor =
            UIColor(named: "on-surface")
        
        restaurantCategoryLabel.font =
            Resources.Fonts.Inter.regular(size: 13)
        
        restaurantCategoryLabel.textColor =
            UIColor(named: "on-surface-variant")
        
        restaurantSeparator.backgroundColor =
            UIColor(named: "surface-variant")
        
        
        // MARK: Rating
        
        ratingTitleLabel.text = "Tap to Rate"
        
        ratingTitleLabel.font =
            Resources.Fonts.Inter.semiBold(size: 17)
        
        ratingTitleLabel.textColor =
            UIColor(named: "on-surface")
        
        starsStackView.axis = .horizontal
        starsStackView.spacing = 8
        starsStackView.alignment = .center
        starsStackView.distribution = .fill
        
        
        // MARK: Experience
        
        experienceTitleLabel.text = "Your Experience"
        
        experienceTitleLabel.font =
            Resources.Fonts.Inter.semiBold(size: 17)
        
        experienceTitleLabel.textColor =
            UIColor(named: "on-surface")
        
        
        experienceTextView.backgroundColor =
            UIColor(named: "surface-container-low")
        
        experienceTextView.layer.cornerRadius = 8
        experienceTextView.clipsToBounds = true
        
        experienceTextView.font =
            Resources.Fonts.Inter.regular(size: 15)
        
        experienceTextView.textContainerInset =
            UIEdgeInsets(
                top: 16,
                left: 16,
                bottom: 16,
                right: 16
            )
        
        experienceTextView.text =
            placeholderText
        
        experienceTextView.textColor =
            UIColor(named: "on-surface-variant")
        
        experienceTextView.delegate = self
        
        
        // MARK: Bottom
        
        bottomActionView.backgroundColor =
            UIColor(named: "surface-container-lowest")
        
        postReviewButton.backgroundColor =
            UIColor(named: "primary")
        
        postReviewButton.layer.cornerRadius = 14
        
        postReviewButton.setTitle(
            "Post Review",
            for: .normal
        )
        
        postReviewButton.setTitleColor(
            .white,
            for: .normal
        )
        
        postReviewButton.titleLabel?.font =
            Resources.Fonts.Inter.semiBold(size: 17)
        
        postReviewButton.addTarget(
            self,
            action: #selector(postReviewTapped),
            for: .touchUpInside
        )
    }
}


// MARK: - Restaurant

private extension WriteReviewController {
    
    func configureRestaurant() {
        
        restaurantNameLabel.text = restaurant.name
        restaurantCategoryLabel.text = restaurant.category
        
        loadRestaurantImage()
    }
    
    
    func loadRestaurantImage() {
        
        guard let url = restaurant.imageURL else {
            return
        }
        
        URLSession.shared.dataTask(
            with: url
        ) { [weak self] data, _, error in
            
            if let error {
                print(
                    "❌ Restaurant image error:",
                    error
                )
                return
            }
            
            guard
                let data,
                let image = UIImage(data: data)
            else {
                return
            }
            
            DispatchQueue.main.async {
                self?.restaurantImageView.image = image
            }
            
        }.resume()
    }
}


// MARK: - Rating

private extension WriteReviewController {
    
    func configureStars() {
        
        starButtons.removeAll()
        
        for index in 1...5 {
            
            let button = UIButton(type: .system)
            
            button.translatesAutoresizingMaskIntoConstraints = false
            
            button.tag = index
            
            button.setImage(
                UIImage(systemName: "star"),
                for: .normal
            )
            
            button.setImage(
                UIImage(systemName: "star.fill"),
                for: .selected
            )
            
            button.tintColor =
                UIColor(named: "outline-variant")
            
            button.widthAnchor.constraint(
                equalToConstant: 36
            ).isActive = true
            
            button.heightAnchor.constraint(
                equalToConstant: 36
            ).isActive = true
            
            button.addTarget(
                self,
                action: #selector(starTapped(_:)),
                for: .touchUpInside
            )
            
            starsStackView.addArrangedSubview(button)
            
            starButtons.append(button)
        }
    }
    
    
    @objc
    func starTapped(
        _ sender: UIButton
    ) {
        
        selectedRating = sender.tag
        
        for button in starButtons {
            
            let selected =
                button.tag <= selectedRating
            
            button.isSelected = selected
            
            button.tintColor = selected
                ? UIColor(named: "primary-container")
                : UIColor(named: "outline-variant")
        }
    }
}


// MARK: - Actions

private extension WriteReviewController {
    
    @objc
    func closeTapped() {
        
        dismiss(animated: true)
    }
    
    
    @objc
    func postReviewTapped() {
        
        let text =
            experienceTextView.text
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                )
        
        // Rating is required
        guard selectedRating > 0 else {
            
            showAlert(
                title: "Rating Required",
                message: "Please select a rating before posting your review."
            )
            
            return
        }
        
        // Text is optional
        let reviewText =
            text == placeholderText
            ? ""
            : text
        
        postReview(
            rating: selectedRating,
            text: reviewText
        )
    }
    
    
    func postReview(
        rating: Int,
        text: String
    ) {
        
        postReviewButton.isEnabled = false
        
        Task { [weak self] in
            
            guard let self else {
                return
            }
            
            do {
                
                let review =
                    try await networkService.createReview(
                        restaurantID: restaurant.id,
                        rating: rating,
                        text: text
                    )
                
                await MainActor.run {
                    
                    self.postReviewButton.isEnabled = true
                    
                    self.showAlert(
                        title: "Review Posted! ⭐️",
                        message: "Thank you for sharing your experience."
                    ) {
                        
                        self.onReviewChanged?()
                        
                        self.dismiss(
                            animated: true
                        )
                    }
                }
                
            } catch {
                
                print(
                    "❌ Failed to create review:",
                    error
                )
                
                await MainActor.run {
                    
                    self.postReviewButton.isEnabled = true
                    
                    switch error {
                        
                    case NetworkError.serverError(let message):
                        
                        self.showAlert(
                            title: "Unable to Post",
                            message: message
                        )
                        
                    case NetworkError.unauthorized:
                        
                        self.showAlert(
                            title: "Login Required",
                            message: "Please login to write a review."
                        )
                        
                    default:
                        
                        self.showAlert(
                            title: "Something Went Wrong",
                            message: "Please check your connection and try again."
                        )
                    }
                }
            }
        }
    }
    
    
    func showAlert(
        title: String,
        message: String,
        buttonTitle: String = "OK",
        completion: (() -> Void)? = nil
    ) {
        
        let alert =
            UIAlertController(
                title: title,
                message: message,
                preferredStyle: .alert
            )
        
        alert.addAction(
            UIAlertAction(
                title: buttonTitle,
                style: .default
            ) { _ in
                
                completion?()
            }
        )
        
        present(
            alert,
            animated: true
        )
    }
}


// MARK: - UITextViewDelegate

extension WriteReviewController: UITextViewDelegate {
    
    func textViewDidBeginEditing(
        _ textView: UITextView
    ) {
        
        if textView.textColor ==
            UIColor(named: "on-surface-variant") {
            
            textView.text = ""
            
            textView.textColor =
                UIColor(named: "on-surface")
        }
    }
    
    
    func textViewDidEndEditing(
        _ textView: UITextView
    ) {
        
        let text =
            textView.text
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                )
        
        if text.isEmpty {
            
            textView.text =
                placeholderText
            
            textView.textColor =
                UIColor(named: "on-surface-variant")
        }
    }
}
