//
//  AllRestaurantCell.swift
//  TabeMiru
//

import UIKit

final class AllRestaurantCell: UICollectionViewCell {

    // MARK: - Views

    private let restaurantImageView: UIImageView = {

        let imageView = UIImageView()

        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true

        return imageView
    }()

    private let ratingContainer: UIView = {

        let view = UIView()

        view.backgroundColor = .white
        view.layer.cornerRadius = 12

        return view
    }()

    private let starImageView: UIImageView = {

        let imageView = UIImageView(
            image: UIImage(
                systemName: "star.fill"
            )
        )

        imageView.tintColor =
            UIColor(named: "primary")

        imageView.contentMode = .scaleAspectFit

        return imageView
    }()

    private let ratingLabel: UILabel = {

        let label = UILabel()

        label.font =
            Resources.Fonts.Manrope.regular(
                size: 11
            )

        label.textColor =
            UIColor(named: "on-surface")

        return label
    }()

    private let nameLabel: UILabel = {

        let label = UILabel()

        label.font =
            Resources.Fonts.Manrope.semiBold(
                size: 20
            )

        label.textColor =
            UIColor(named: "on-surface")

        label.numberOfLines = 1

        return label
    }()

    private let infoLabel: UILabel = {

        let label = UILabel()

        label.font =
            Resources.Fonts.Manrope.regular(
                size: 14
            )

        label.textColor =
            UIColor(named: "on-surface")?
                .withAlphaComponent(0.65)

        label.numberOfLines = 1

        return label
    }()

    // MARK: - Image Task

    private var imageTask: URLSessionDataTask?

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

        contentView.addSubview(
            restaurantImageView
        )

        contentView.addSubview(
            ratingContainer
        )

        ratingContainer.addSubview(
            starImageView
        )

        ratingContainer.addSubview(
            ratingLabel
        )

        contentView.addSubview(
            nameLabel
        )

        contentView.addSubview(
            infoLabel
        )
    }

    // MARK: - Layout

    private func layoutViews() {

        restaurantImageView.translatesAutoresizingMaskIntoConstraints =
            false

        ratingContainer.translatesAutoresizingMaskIntoConstraints =
            false

        starImageView.translatesAutoresizingMaskIntoConstraints =
            false

        ratingLabel.translatesAutoresizingMaskIntoConstraints =
            false

        nameLabel.translatesAutoresizingMaskIntoConstraints =
            false

        infoLabel.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            // MARK: Image

            restaurantImageView.topAnchor.constraint(
                equalTo:
                    contentView.topAnchor
            ),

            restaurantImageView.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor
            ),

            restaurantImageView.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor
            ),

            restaurantImageView.heightAnchor.constraint(
                equalToConstant:
                    122
            ),

            // MARK: Rating

            ratingContainer.topAnchor.constraint(
                equalTo:
                    restaurantImageView.topAnchor,
                constant:
                    8
            ),

            ratingContainer.trailingAnchor.constraint(
                equalTo:
                    restaurantImageView.trailingAnchor,
                constant:
                    -8
            ),

            ratingContainer.heightAnchor.constraint(
                equalToConstant:
                    24
            ),

            // MARK: Star

            starImageView.leadingAnchor.constraint(
                equalTo:
                    ratingContainer.leadingAnchor,
                constant:
                    7
            ),

            starImageView.centerYAnchor.constraint(
                equalTo:
                    ratingContainer.centerYAnchor
            ),

            starImageView.widthAnchor.constraint(
                equalToConstant:
                    10
            ),

            starImageView.heightAnchor.constraint(
                equalToConstant:
                    10
            ),

            // MARK: Rating

            ratingLabel.leadingAnchor.constraint(
                equalTo:
                    starImageView.trailingAnchor,
                constant:
                    3
            ),

            ratingLabel.trailingAnchor.constraint(
                equalTo:
                    ratingContainer.trailingAnchor,
                constant:
                    -7
            ),

            ratingLabel.centerYAnchor.constraint(
                equalTo:
                    ratingContainer.centerYAnchor
            ),

            // MARK: Name

            nameLabel.topAnchor.constraint(
                equalTo:
                    restaurantImageView.bottomAnchor,
                constant:
                    9
            ),

            nameLabel.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant:
                    10
            ),

            nameLabel.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant:
                    -10
            ),

            // MARK: Info

            infoLabel.topAnchor.constraint(
                equalTo:
                    nameLabel.bottomAnchor,
                constant:
                    4
            ),

            infoLabel.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant:
                    10
            ),

            infoLabel.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant:
                    -10
            ),

            infoLabel.bottomAnchor.constraint(
                equalTo:
                    contentView.bottomAnchor,
                constant:
                    -10
            )
        ])
    }

    // MARK: - Configure

    private func configure() {

        contentView.backgroundColor = .white

        contentView.layer.cornerRadius = 10

        contentView.clipsToBounds = true
    }

    // MARK: - Public

    func configure(
        imageURL: String,
        title: String,
        category: String,
        status: String,
        rating: String,
        distance: String
    ) {

        imageTask?.cancel()

        nameLabel.text = title

        ratingLabel.text = rating

        configureInfoLabel(
            category: category,
            status: status,
            distance: distance
        )

        restaurantImageView.image = nil

        loadImage(
            from: imageURL
        )
    }

    // MARK: - Info Label

    private func configureInfoLabel(
        category: String,
        status: String,
        distance: String
    ) {

        let separator = " • "

        let fullText =
            "\(category)\(separator)\(status)\(separator)\(distance)"

        let attributedString =
            NSMutableAttributedString(
                string: fullText
            )

        let normalColor =
            UIColor(
                named: "on-surface"
            )?.withAlphaComponent(0.65)
            ?? .secondaryLabel

        let statusColor: UIColor =
            status == Resources.Strings.Common.open
            ? .systemGreen
            : .systemRed

        attributedString.addAttributes(
            [
                .font:
                    Resources.Fonts.Manrope.regular(
                        size: 14
                    ),
                .foregroundColor:
                    normalColor
            ],
            range:
                NSRange(
                    location: 0,
                    length: attributedString.length
                )
        )

        if let statusRange =
            fullText.range(
                of: status
            ) {

            let nsRange =
                NSRange(
                    statusRange,
                    in: fullText
                )

            attributedString.addAttributes(
                [
                    .foregroundColor:
                        statusColor,
                    .font:
                        Resources.Fonts.Manrope.semiBold(
                            size: 14
                        )
                ],
                range: nsRange
            )
        }

        infoLabel.attributedText =
            attributedString
    }

    // MARK: - Image

    private func loadImage(
        from urlString: String
    ) {

        guard
            let url =
                URL(
                    string:
                        urlString
                )
        else {
            return
        }

        imageTask =
            URLSession.shared.dataTask(
                with: url
            ) { [weak self] data, _, _ in

                guard
                    let data,
                    let image =
                        UIImage(
                            data: data
                        )
                else {
                    return
                }

                DispatchQueue.main.async {

                    guard
                        let self,
                        self.imageTask != nil
                    else {
                        return
                    }

                    self.restaurantImageView.image =
                        image
                }
            }

        imageTask?.resume()
    }

    // MARK: - Reuse

    override func prepareForReuse() {

        super.prepareForReuse()

        imageTask?.cancel()
        imageTask = nil

        restaurantImageView.image = nil

        nameLabel.text = nil

        ratingLabel.text = nil

        infoLabel.attributedText = nil
    }
}
