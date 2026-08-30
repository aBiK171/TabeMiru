//
//  PopularRestaurantCell.swift
//  TabeMiru
//

import UIKit

final class PopularRestaurantCell: UICollectionViewCell {

    // MARK: - Views

    private let imageView = UIImageView()

    private let titleLabel = UILabel()
    private let ratingLabel = UILabel()
    private let cuisineLabel = UILabel()
    private let statusLabel = UILabel()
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

        imageView.image = nil

        titleLabel.text = nil
        ratingLabel.text = nil
        cuisineLabel.text = nil
        statusLabel.text = nil
        distanceLabel.text = nil

        statusLabel.textColor = nil
    }

    // MARK: - Add Views

    private func addViews() {

        contentView.addSubview(
            imageView
        )

        contentView.addSubview(
            titleLabel
        )

        contentView.addSubview(
            ratingLabel
        )

        contentView.addSubview(
            cuisineLabel
        )

        contentView.addSubview(
            statusLabel
        )

        contentView.addSubview(
            distanceLabel
        )
    }

    // MARK: - Layout

    private func layoutViews() {

        imageView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        ratingLabel.translatesAutoresizingMaskIntoConstraints = false
        cuisineLabel.translatesAutoresizingMaskIntoConstraints = false
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        distanceLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            // MARK: Image

            imageView.topAnchor.constraint(
                equalTo: contentView.topAnchor
            ),

            imageView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor
            ),

            imageView.widthAnchor.constraint(
                equalToConstant: 120
            ),

            imageView.heightAnchor.constraint(
                equalToConstant: 120
            ),

            imageView.bottomAnchor.constraint(
                lessThanOrEqualTo: contentView.bottomAnchor
            ),

            // MARK: Title

            titleLabel.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 12
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo: imageView.trailingAnchor,
                constant: 16
            ),

            titleLabel.trailingAnchor.constraint(
                equalTo: statusLabel.leadingAnchor,
                constant: -8
            ),

            // MARK: Status

            statusLabel.centerYAnchor.constraint(
                equalTo: titleLabel.centerYAnchor
            ),

            statusLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -12
            ),

            // MARK: Rating

            ratingLabel.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor,
                constant: 8
            ),

            ratingLabel.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),

            ratingLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -12
            ),

            // MARK: Cuisine

            cuisineLabel.topAnchor.constraint(
                equalTo: ratingLabel.bottomAnchor,
                constant: 8
            ),

            cuisineLabel.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),

            cuisineLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -12
            ),

            // MARK: Distance

            distanceLabel.topAnchor.constraint(
                equalTo: cuisineLabel.bottomAnchor,
                constant: 8
            ),

            distanceLabel.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),

            distanceLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -12
            ),

            distanceLabel.bottomAnchor.constraint(
                lessThanOrEqualTo: contentView.bottomAnchor,
                constant: -12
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

        contentView.layer.cornerRadius = 20

        contentView.clipsToBounds = true

        // MARK: Image

        imageView.contentMode =
            .scaleAspectFill

        imageView.clipsToBounds = true

        imageView.backgroundColor =
            .systemGray5

        // MARK: Title

        titleLabel.font =
            Resources.Fonts.Manrope.bold(
                size: 17
            )

        titleLabel.textColor =
            UIColor(
                named: "on-surface"
            )

        titleLabel.numberOfLines = 1

        // MARK: Rating

        ratingLabel.font =
            Resources.Fonts.Manrope.regular(
                size: 14
            )

        ratingLabel.textColor =
            UIColor(
                named: "on-surface-variant"
            )

        // MARK: Cuisine

        cuisineLabel.font =
            Resources.Fonts.Manrope.regular(
                size: 14
            )

        cuisineLabel.textColor =
            UIColor(
                named: "on-surface-variant"
            )

        cuisineLabel.numberOfLines = 1

        // MARK: Status

        statusLabel.font =
            Resources.Fonts.Manrope.regular(
                size: 13
            )

        statusLabel.numberOfLines = 1

        // MARK: Distance

        distanceLabel.font =
            Resources.Fonts.Manrope.regular(
                size: 14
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
        rating: Double,
        cuisine: String,
        distance: String,
        openingTime: String?,
        closingTime: String?
    ) {

        // MARK: Text

        titleLabel.text =
            title

        ratingLabel.text =
            "★ \(rating)"

        cuisineLabel.text =
            cuisine

        distanceLabel.text =
            "➤ \(distance)"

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

        imageView.image =
            UIImage(
                systemName: "photo"
            )

        // MARK: Image URL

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
                    let image = UIImage(data: data),
                    error == nil
                else {
                    return
                }

                DispatchQueue.main.async {

                    self.imageView.image =
                        image
                }
            }

        imageTask?.resume()
    }
}
