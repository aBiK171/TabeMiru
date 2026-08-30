//
//  RestaurantByCategoryCell.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 20/08/26.
//

import UIKit

final class RestaurantByCategoryCell: UICollectionViewCell {

    // MARK: - Views

    private let restaurantImageView = UIImageView()

    private let ratingView = UIView()
    private let ratingImageView = UIImageView()
    private let ratingLabel = UILabel()

    private let titleLabel = UILabel()
    private let statusLabel = UILabel()

    private let titleStatusStackView = UIStackView()

    private let categoryLabel = UILabel()

    private let locationImageView = UIImageView()
    private let distanceLabel = UILabel()


    // MARK: - Image Task

    private var imageTask: URLSessionDataTask?


    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)

        addViews()
        layoutViews()
        configure()
    }

    required init?(coder: NSCoder) {
        fatalError(
            "init(coder:) has not been implemented"
        )
    }


    // MARK: - Reuse

    override func prepareForReuse() {
        super.prepareForReuse()

        imageTask?.cancel()
        imageTask = nil

        restaurantImageView.image = nil

        titleLabel.text = nil
        categoryLabel.text = nil
        statusLabel.text = nil
        distanceLabel.text = nil
        ratingLabel.text = nil

        statusLabel.textColor = nil
    }


    // MARK: - Add Views

    private func addViews() {

        contentView.addSubview(
            restaurantImageView
        )

        contentView.addSubview(
            ratingView
        )

        ratingView.addSubview(
            ratingImageView
        )

        ratingView.addSubview(
            ratingLabel
        )

        contentView.addSubview(
            titleStatusStackView
        )

        titleStatusStackView.addArrangedSubview(
            titleLabel
        )

        titleStatusStackView.addArrangedSubview(
            statusLabel
        )

        contentView.addSubview(
            categoryLabel
        )

        contentView.addSubview(
            locationImageView
        )

        contentView.addSubview(
            distanceLabel
        )
    }


    // MARK: - Layout

    private func layoutViews() {

        restaurantImageView.translatesAutoresizingMaskIntoConstraints =
            false

        ratingView.translatesAutoresizingMaskIntoConstraints =
            false

        ratingImageView.translatesAutoresizingMaskIntoConstraints =
            false

        ratingLabel.translatesAutoresizingMaskIntoConstraints =
            false

        titleStatusStackView.translatesAutoresizingMaskIntoConstraints =
            false

        titleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        statusLabel.translatesAutoresizingMaskIntoConstraints =
            false

        categoryLabel.translatesAutoresizingMaskIntoConstraints =
            false

        locationImageView.translatesAutoresizingMaskIntoConstraints =
            false

        distanceLabel.translatesAutoresizingMaskIntoConstraints =
            false


        NSLayoutConstraint.activate([

            // MARK: Image

            restaurantImageView.topAnchor.constraint(
                equalTo: contentView.topAnchor
            ),

            restaurantImageView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor
            ),

            restaurantImageView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor
            ),

            restaurantImageView.heightAnchor.constraint(
                equalToConstant: 160
            ),


            // MARK: Rating

            ratingView.topAnchor.constraint(
                equalTo: restaurantImageView.topAnchor,
                constant: 12
            ),

            ratingView.trailingAnchor.constraint(
                equalTo: restaurantImageView.trailingAnchor,
                constant: -12
            ),

            ratingView.heightAnchor.constraint(
                equalToConstant: 28
            ),

            ratingImageView.leadingAnchor.constraint(
                equalTo: ratingView.leadingAnchor,
                constant: 8
            ),

            ratingImageView.centerYAnchor.constraint(
                equalTo: ratingView.centerYAnchor
            ),

            ratingImageView.widthAnchor.constraint(
                equalToConstant: 14
            ),

            ratingImageView.heightAnchor.constraint(
                equalToConstant: 14
            ),

            ratingLabel.leadingAnchor.constraint(
                equalTo: ratingImageView.trailingAnchor,
                constant: 4
            ),

            ratingLabel.trailingAnchor.constraint(
                equalTo: ratingView.trailingAnchor,
                constant: -8
            ),

            ratingLabel.centerYAnchor.constraint(
                equalTo: ratingView.centerYAnchor
            ),


            // MARK: Title + Status

            titleStatusStackView.topAnchor.constraint(
                equalTo: restaurantImageView.bottomAnchor,
                constant: 12
            ),

            titleStatusStackView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 16
            ),

            titleStatusStackView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),

            titleStatusStackView.heightAnchor.constraint(
                equalToConstant: 22
            ),


            // MARK: Category

            categoryLabel.topAnchor.constraint(
                equalTo: titleStatusStackView.bottomAnchor,
                constant: 4
            ),

            categoryLabel.leadingAnchor.constraint(
                equalTo: titleStatusStackView.leadingAnchor
            ),

            categoryLabel.trailingAnchor.constraint(
                equalTo: titleStatusStackView.trailingAnchor
            ),


            // MARK: Location

            locationImageView.topAnchor.constraint(
                equalTo: categoryLabel.bottomAnchor,
                constant: 8
            ),

            locationImageView.leadingAnchor.constraint(
                equalTo: titleStatusStackView.leadingAnchor
            ),

            locationImageView.widthAnchor.constraint(
                equalToConstant: 14
            ),

            locationImageView.heightAnchor.constraint(
                equalToConstant: 14
            ),


            // MARK: Distance

            distanceLabel.leadingAnchor.constraint(
                equalTo: locationImageView.trailingAnchor,
                constant: 4
            ),

            distanceLabel.centerYAnchor.constraint(
                equalTo: locationImageView.centerYAnchor
            ),

            distanceLabel.trailingAnchor.constraint(
                equalTo: titleStatusStackView.trailingAnchor
            ),

            distanceLabel.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -16
            )
        ])
    }


    // MARK: - Configure UI

    private func configure() {

        // MARK: Card

        contentView.backgroundColor =
            UIColor(
                named: "whiteColor"
            )

        contentView.layer.borderColor =
            UIColor(
                named: "surface-container"
            )?.cgColor

        contentView.layer.borderWidth = 1

        contentView.layer.cornerRadius = 12

        contentView.layer.masksToBounds = true


        // MARK: Image

        restaurantImageView.contentMode =
            .scaleAspectFill

        restaurantImageView.clipsToBounds = true


        // MARK: Rating

        ratingView.backgroundColor =
            UIColor.white.withAlphaComponent(0.9)

        ratingView.layer.cornerRadius = 14

        ratingImageView.image =
            UIImage(
                systemName: "star.fill"
            )

        ratingImageView.tintColor =
            UIColor(
                named: "primary-container"
            )

        ratingLabel.font =
            Resources.Fonts.Inter.medium(
                size: 11
            )

        ratingLabel.textColor =
            UIColor(
                named: "on-surface"
            )


        // MARK: Title + Status Stack

        titleStatusStackView.axis =
            .horizontal

        titleStatusStackView.alignment =
            .center

        titleStatusStackView.spacing =
            8

        titleStatusStackView.distribution =
            .fill


        // MARK: Title

        titleLabel.font =
            Resources.Fonts.Manrope.semiBold(
                size: 17
            )

        titleLabel.textColor =
            UIColor(
                named: "on-background"
            )

        titleLabel.numberOfLines = 1

        titleLabel.setContentHuggingPriority(
            .defaultLow,
            for: .horizontal
        )

        titleLabel.setContentCompressionResistancePriority(
            .defaultLow,
            for: .horizontal
        )


        // MARK: Status

        statusLabel.font =
            Resources.Fonts.Inter.medium(
                size: 12
            )

        statusLabel.numberOfLines = 1

        statusLabel.setContentHuggingPriority(
            .required,
            for: .horizontal
        )

        statusLabel.setContentCompressionResistancePriority(
            .required,
            for: .horizontal
        )

        // MARK: Category

        categoryLabel.font =
            Resources.Fonts.Inter.medium(
                size: 13
            )

        categoryLabel.textColor =
            UIColor(
                named: "on-surface-variant"
            )


        // MARK: Location

        locationImageView.image =
            UIImage(
                systemName: "location.fill"
            )

        locationImageView.tintColor =
            UIColor(
                named: "on-surface-variant"
            )


        // MARK: Distance

        distanceLabel.font =
            Resources.Fonts.Inter.medium(
                size: 11
            )

        distanceLabel.textColor =
            UIColor(
                named: "on-surface-variant"
            )
    }


    // MARK: - Public Configure

    func configure(
        imageURL: URL?,
        title: String,
        category: String,
        price: String,
        rating: String,
        distance: String,
        openingTime: String?,
        closingTime: String?
    ) {

        // MARK: Text

        titleLabel.text =
            title

        categoryLabel.text =
            category

        ratingLabel.text =
            rating

        distanceLabel.text =
            distance


        // MARK: Open / Closed

        let isOpen =
            RestaurantStatusService.shared.isOpen(
                openingTime: openingTime,
                closingTime: closingTime
            )

        if isOpen {

            statusLabel.text =
                "● \(Resources.Strings.Common.open)"

            statusLabel.textColor =
                .systemGreen

        } else {

            statusLabel.text =
                "● \(Resources.Strings.Common.closed)"

            statusLabel.textColor =
                .systemRed
        }


        // MARK: Default Image

        restaurantImageView.image =
            UIImage(
                systemName: "photo"
            )


        guard let imageURL else {
            return
        }


        // MARK: Cancel Previous Task

        imageTask?.cancel()


        // MARK: Load Image

        imageTask =
            URLSession.shared.dataTask(
                with: imageURL
            ) { [weak self] data, _, error in

                guard
                    let self,
                    let data,
                    let image =
                        UIImage(data: data),
                    error == nil
                else {
                    return
                }

                DispatchQueue.main.async {

                    self.restaurantImageView.image =
                        image
                }
            }

        imageTask?.resume()
    }
}
