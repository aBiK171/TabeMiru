//
//  EditReviewController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 22/08/26.
//

import UIKit

final class EditReviewController: BaseController {
    
    // MARK: - Properties
    
    private let restaurant: Restaurant
    private let review: Review
    
    private let networkService = NetworkService()
    
    var onReviewChanged: (() -> Void)?
    
    // MARK: - Views
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let titleLabel = UILabel()
    private let restaurantLabel = UILabel()
    
    private let ratingTitleLabel = UILabel()
    private let ratingStackView = UIStackView()
    
    private let reviewTitleLabel = UILabel()
    private let textView = UITextView()
    
    private let saveButton = UIButton(type: .system)
    private let cancelButton = UIButton(type: .system)
    private let deleteButton = UIButton(type: .system)
    private var ratingButtons: [UIButton] = []
    private var selectedRating: Int
    
    // MARK: - Init
    
    init(
        restaurant: Restaurant,
        review: Review
    ) {
        self.restaurant = restaurant
        self.review = review
        self.selectedRating = review.rating
        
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
        
        configureReview()
    }
    
    override func viewWillAppear(
        _ animated: Bool
    ) {
        super.viewWillAppear(animated)
        
        navigationController?.setNavigationBarHidden(
            true,
            animated: false
        )
        
        tabBarController?.tabBar.isHidden = true
    }
    
    override func viewWillDisappear(
        _ animated: Bool
    ) {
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
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(restaurantLabel)
        
        contentView.addSubview(ratingTitleLabel)
        contentView.addSubview(ratingStackView)
        
        contentView.addSubview(reviewTitleLabel)
        contentView.addSubview(textView)
        
        contentView.addSubview(saveButton)
        contentView.addSubview(cancelButton)
        contentView.addSubview(deleteButton)
    }
    
    // MARK: - Layout
    
    override func layoutViews() {
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        restaurantLabel.translatesAutoresizingMaskIntoConstraints = false
        
        ratingTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        ratingStackView.translatesAutoresizingMaskIntoConstraints = false
        
        reviewTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        textView.translatesAutoresizingMaskIntoConstraints = false
        
        saveButton.translatesAutoresizingMaskIntoConstraints = false
        cancelButton.translatesAutoresizingMaskIntoConstraints = false
        deleteButton.translatesAutoresizingMaskIntoConstraints = false
        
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
            
            // MARK: Title
            
            titleLabel.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 70
            ),
            
            titleLabel.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 24
            ),
            
            titleLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -24
            ),
            
            // MARK: Restaurant
            
            restaurantLabel.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor,
                constant: 8
            ),
            
            restaurantLabel.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            
            restaurantLabel.trailingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor
            ),
            
            // MARK: Rating Title
            
            ratingTitleLabel.topAnchor.constraint(
                equalTo: restaurantLabel.bottomAnchor,
                constant: 40
            ),
            
            ratingTitleLabel.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            
            ratingTitleLabel.trailingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor
            ),
            
            // MARK: Rating
            
            ratingStackView.topAnchor.constraint(
                equalTo: ratingTitleLabel.bottomAnchor,
                constant: 14
            ),
            
            ratingStackView.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            
            ratingStackView.heightAnchor.constraint(
                equalToConstant: 44
            ),
            
            // MARK: Review Title
            
            reviewTitleLabel.topAnchor.constraint(
                equalTo: ratingStackView.bottomAnchor,
                constant: 32
            ),
            
            reviewTitleLabel.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            
            reviewTitleLabel.trailingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor
            ),
            
            // MARK: Text View
            
            textView.topAnchor.constraint(
                equalTo: reviewTitleLabel.bottomAnchor,
                constant: 12
            ),
            
            textView.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            
            textView.trailingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor
            ),
            
            textView.heightAnchor.constraint(
                equalToConstant: 180
            ),
            
            // MARK: Save
            
            saveButton.topAnchor.constraint(
                equalTo: textView.bottomAnchor,
                constant: 24
            ),
            
            saveButton.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            
            saveButton.trailingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor
            ),
            
            saveButton.heightAnchor.constraint(
                equalToConstant: 56
            ),
            
            // MARK: Cancel

            cancelButton.topAnchor.constraint(
                equalTo: saveButton.bottomAnchor,
                constant: 12
            ),

            cancelButton.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),

            cancelButton.trailingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor
            ),

            cancelButton.heightAnchor.constraint(
                equalToConstant: 52
            ),

            // MARK: Delete

            deleteButton.topAnchor.constraint(
                equalTo: cancelButton.bottomAnchor,
                constant: 12
            ),

            deleteButton.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),

            deleteButton.trailingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor
            ),

            deleteButton.heightAnchor.constraint(
                equalToConstant: 52
            ),

            deleteButton.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -40
            )
        ])
    }
    
    // MARK: - Configure
    
    override func configure() {
        super.configure()
        
        view.backgroundColor = UIColor(
            named: "bgColor"
        )
        
        scrollView.showsVerticalScrollIndicator = false
        scrollView.contentInsetAdjustmentBehavior = .never
        
        // MARK: Title
        
        titleLabel.text = "Edit Review"
        
        titleLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 30
            )
        
        titleLabel.textColor = UIColor(
            named: "on-surface"
        )
        
        // MARK: Restaurant
        
        restaurantLabel.font =
            Resources.Fonts.Inter.regular(
                size: 16
            )
        
        restaurantLabel.textColor = UIColor(
            named: "secondary"
        )
        
        restaurantLabel.numberOfLines = 0
        
        // MARK: Rating
        
        ratingTitleLabel.text = "Your Rating"
        
        ratingTitleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 17
            )
        
        ratingTitleLabel.textColor = UIColor(
            named: "on-surface"
        )
        
        ratingStackView.axis = .horizontal
        ratingStackView.spacing = 8
        ratingStackView.alignment = .center
        ratingStackView.distribution = .fill
        
        createRatingButtons()
        
        // MARK: Review
        
        reviewTitleLabel.text = "Your Review"
        
        reviewTitleLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 17
            )
        
        reviewTitleLabel.textColor = UIColor(
            named: "on-surface"
        )
        
        // MARK: Text View
        
        textView.font =
            Resources.Fonts.Inter.regular(
                size: 16
            )
        
        textView.textColor = UIColor(
            named: "on-surface"
        )
        
        textView.backgroundColor = UIColor(
            named: "whiteColor"
        )
        
        textView.layer.cornerRadius = 14
        
        textView.layer.borderWidth = 1
        
        textView.layer.borderColor =
            UIColor(
                named: "surface-container"
            )?.cgColor
        
        textView.textContainerInset = UIEdgeInsets(
            top: 16,
            left: 16,
            bottom: 16,
            right: 16
        )
        
        textView.alwaysBounceVertical = true
        
        // MARK: Save
        
        saveButton.backgroundColor = UIColor(
            named: "primary"
        )
        
        saveButton.layer.cornerRadius = 14
        
        saveButton.setTitle(
            "Save Changes",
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
        
        saveButton.addTarget(
            self,
            action: #selector(saveTapped),
            for: .touchUpInside
        )
        
        // MARK: Cancel
        
        cancelButton.backgroundColor = UIColor(
            named: "surface-container-highest"
        )
        
        cancelButton.layer.cornerRadius = 14
        
        cancelButton.setTitle(
            "Cancel",
            for: .normal
        )
        
        cancelButton.setTitleColor(
            UIColor(named: "primary"),
            for: .normal
        )
        
        cancelButton.titleLabel?.font =
            Resources.Fonts.Inter.semiBold(
                size: 16
            )
        
        cancelButton.addTarget(
            self,
            action: #selector(cancelTapped),
            for: .touchUpInside
        )
        
        // MARK: Delete

        deleteButton.backgroundColor = UIColor(
            named: "whiteColor"
        )

        deleteButton.layer.cornerRadius = 14

        deleteButton.layer.borderWidth = 1

        deleteButton.layer.borderColor =
            UIColor(
                named: "surface-container"
            )?.cgColor

        deleteButton.setImage(
            UIImage(
                systemName: "trash"
            ),
            for: .normal
        )

        deleteButton.setTitle(
            "  Delete Review",
            for: .normal
        )

        deleteButton.setTitleColor(
            UIColor(
                named: "primary"
            ),
            for: .normal
        )

        deleteButton.tintColor =
            UIColor(
                named: "primary"
            )

        deleteButton.titleLabel?.font =
            Resources.Fonts.Inter.semiBold(
                size: 16
            )

        deleteButton.addTarget(
            self,
            action: #selector(deleteTapped),
            for: .touchUpInside
        )
    }
}

// MARK: - Data

private extension EditReviewController {
    
    func configureReview() {
        
        restaurantLabel.text =
            restaurant.name
        
        textView.text =
            review.text
        
        updateRatingButtons()
    }
    
    // MARK: Rating Buttons
    
    func createRatingButtons() {
        
        for index in 1...5 {
            
            let button =
                UIButton(type: .system)
            
            button.translatesAutoresizingMaskIntoConstraints = false
            
            button.tag = index
            
            button.widthAnchor.constraint(
                equalToConstant: 44
            ).isActive = true
            
            button.heightAnchor.constraint(
                equalToConstant: 44
            ).isActive = true
            
            button.setImage(
                UIImage(
                    systemName: "star"
                ),
                for: .normal
            )
            
            button.tintColor =
                UIColor(named: "primary")
            
            button.addTarget(
                self,
                action: #selector(
                    ratingButtonTapped
                ),
                for: .touchUpInside
            )
            
            ratingStackView.addArrangedSubview(
                button
            )
            
            ratingButtons.append(button)
        }
    }
    
    func updateRatingButtons() {
        
        for button in ratingButtons {
            
            let isSelected =
                button.tag <= selectedRating
            
            button.setImage(
                UIImage(
                    systemName:
                        isSelected
                        ? "star.fill"
                        : "star"
                ),
                for: .normal
            )
        }
    }
}

// MARK: - Actions

private extension EditReviewController {
    
    @objc
    func ratingButtonTapped(
        _ sender: UIButton
    ) {
        
        selectedRating =
            sender.tag
        
        updateRatingButtons()
    }
    
    @objc
    func saveTapped() {
        
        let text =
            textView.text.trimmingCharacters(
                in: .whitespacesAndNewlines
            )
        
        // Rating is required
        guard selectedRating > 0 else {
            
            showAlert(
                title: "Rating Required",
                message: "Please select a rating."
            )
            
            return
        }
        
        // Text is optional
        saveButton.isEnabled = false
        
        Task { [weak self] in
            
            guard let self else {
                return
            }
            
            do {
                
                try await networkService.updateReview(
                    reviewID: review.id,
                    rating: selectedRating,
                    text: text
                )
                
                await MainActor.run {
                    
                    self.onReviewChanged?()
                    
                    self.dismiss(
                        animated: true
                    )
                }
                
            } catch {
                
                await MainActor.run {
                    
                    self.saveButton.isEnabled = true
                    
                    self.showAlert(
                        title: "Error",
                        message: "Failed to update your review. Please try again."
                    )
                }
                
                print(
                    "❌ Failed to update review:",
                    error
                )
            }
        }
    }
    
    @objc
    func cancelTapped() {
        
        dismiss(
            animated: true
        )
    }
    
    @objc
    func deleteTapped() {
        
        let alert = UIAlertController(
            title: "Delete Review?",
            message: "Are you sure you want to delete your review? This action cannot be undone.",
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
                title: "Delete",
                style: .destructive
            ) { [weak self] _ in
                
                self?.deleteReview()
            }
        )
        
        present(
            alert,
            animated: true
        )
    }
    
    func deleteReview() {
        
        deleteButton.isEnabled = false
        saveButton.isEnabled = false
        cancelButton.isEnabled = false
        
        Task { [weak self] in
            
            guard let self else {
                return
            }
            
            do {
                
                try await networkService.deleteReview(
                    reviewID: review.id
                )
                
                await MainActor.run {
                    
                    self.onReviewChanged?()
                    
                    self.dismiss(
                        animated: true
                    )
                }
                
            } catch {
                
                await MainActor.run {
                    
                    self.deleteButton.isEnabled = true
                    self.saveButton.isEnabled = true
                    self.cancelButton.isEnabled = true
                    
                    self.showAlert(
                        title: "Error",
                        message: "Failed to delete your review. Please try again."
                    )
                }
                
                print(
                    "❌ Failed to delete review:",
                    error
                )
            }
        }
    }
    
    // MARK: Alert
    
    func showAlert(
        title: String,
        message: String
    ) {
        
        let alert =
            UIAlertController(
                title: title,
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
// MARK: - Delete Review

extension NetworkService {

    func deleteReview(
        reviewID: Int
    ) async throws {

        let url = try makeURL(
            "/api/restaurants/reviews/\(reviewID)/"
        )

        var request = URLRequest(
            url: url
        )

        request.httpMethod = "DELETE"

        try addAuthorization(
            to: &request
        )

        let (
            data,
            response
        ) = try await URLSession.shared.data(
            for: request
        )

        let httpResponse = try validateResponse(
            response
        )

        print(
            "🗑️ Delete review status:",
            httpResponse.statusCode
        )

        print(
            "🗑️ Delete review response:",
            String(
                data: data,
                encoding: .utf8
            ) ?? "No response"
        )
    }
}
