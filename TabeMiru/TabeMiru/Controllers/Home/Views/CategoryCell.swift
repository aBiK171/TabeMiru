//
//  CategoryCell.swift
//  TabeMiru
//

import UIKit

final class CategoryCell: UICollectionViewCell {

    // MARK: - Views

    private let titleLabel = UILabel()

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

        titleLabel.text = nil
    }

    // MARK: - Add Views

    private func addViews() {

        contentView.addSubview(
            titleLabel
        )
    }

    // MARK: - Layout

    private func layoutViews() {

        titleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            titleLabel.centerYAnchor.constraint(
                equalTo:
                    contentView.centerYAnchor
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    contentView.leadingAnchor,
                constant: 16
            ),

            titleLabel.trailingAnchor.constraint(
                equalTo:
                    contentView.trailingAnchor,
                constant: -16
            )
        ])
    }

    // MARK: - Configure

    private func configure() {

        contentView.layer.cornerRadius = 22

        titleLabel.font =
            Resources.Fonts.Inter.medium(
                size: 13
            )

        titleLabel.textAlignment = .center

        titleLabel.numberOfLines = 1

        titleLabel.adjustsFontSizeToFitWidth =
            true

        titleLabel.minimumScaleFactor = 0.8
    }

    // MARK: - Public Configure

    func configure(
        title: String,
        isSelected: Bool
    ) {

        titleLabel.text = title

        if isSelected {

            contentView.backgroundColor =
                UIColor(named: "primary")

            titleLabel.textColor =
                UIColor(named: "whiteColor")

        } else {

            contentView.backgroundColor =
                UIColor(named: "inActive")

            titleLabel.textColor =
                UIColor(named: "on-surface-variant")
        }
    }
}
