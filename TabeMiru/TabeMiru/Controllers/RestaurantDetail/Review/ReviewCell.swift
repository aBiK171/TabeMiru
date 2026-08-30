//
//  ReviewCell.swift
//  TabeMiru
//

import UIKit

final class ReviewCell: UITableViewCell {
    
    // MARK: - Views
    
    private let containerView = UIView()
    
    private let usernameLabel = UILabel()
    private let ratingLabel = UILabel()
    private let textLabelView = UILabel()
    private let dateLabel = UILabel()
    
    // MARK: - Init
    
    override init(
        style: UITableViewCell.CellStyle,
        reuseIdentifier: String?
    ) {
        super.init(
            style: style,
            reuseIdentifier: reuseIdentifier
        )
        
        addViews()
        layoutViews()
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Add Views
    
    private func addViews() {
        
        contentView.addSubview(containerView)
        
        containerView.addSubview(usernameLabel)
        containerView.addSubview(ratingLabel)
        containerView.addSubview(textLabelView)
        containerView.addSubview(dateLabel)
    }
    
    // MARK: - Layout
    
    private func layoutViews() {
        
        containerView.translatesAutoresizingMaskIntoConstraints = false
        usernameLabel.translatesAutoresizingMaskIntoConstraints = false
        ratingLabel.translatesAutoresizingMaskIntoConstraints = false
        textLabelView.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            containerView.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 8
            ),
            
            containerView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 20
            ),
            
            containerView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -20
            ),
            
            containerView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -8
            ),
            
            // Username
            
            usernameLabel.topAnchor.constraint(
                equalTo: containerView.topAnchor,
                constant: 16
            ),
            
            usernameLabel.leadingAnchor.constraint(
                equalTo: containerView.leadingAnchor,
                constant: 16
            ),
            
            usernameLabel.trailingAnchor.constraint(
                equalTo: ratingLabel.leadingAnchor,
                constant: -8
            ),
            
            // Rating
            
            ratingLabel.centerYAnchor.constraint(
                equalTo: usernameLabel.centerYAnchor
            ),
            
            ratingLabel.trailingAnchor.constraint(
                equalTo: containerView.trailingAnchor,
                constant: -16
            ),
            
            // Text
            
            textLabelView.topAnchor.constraint(
                equalTo: usernameLabel.bottomAnchor,
                constant: 10
            ),
            
            textLabelView.leadingAnchor.constraint(
                equalTo: containerView.leadingAnchor,
                constant: 16
            ),
            
            textLabelView.trailingAnchor.constraint(
                equalTo: containerView.trailingAnchor,
                constant: -16
            ),
            
            // Date
            
            dateLabel.topAnchor.constraint(
                equalTo: textLabelView.bottomAnchor,
                constant: 10
            ),
            
            dateLabel.leadingAnchor.constraint(
                equalTo: containerView.leadingAnchor,
                constant: 16
            ),
            
            dateLabel.trailingAnchor.constraint(
                equalTo: containerView.trailingAnchor,
                constant: -16
            ),
            
            dateLabel.bottomAnchor.constraint(
                equalTo: containerView.bottomAnchor,
                constant: -16
            )
        ])
    }
    
    // MARK: - Configure
    
    private func configure() {
        
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.backgroundColor = UIColor(
            named: "bgColor"
        )
        
        containerView.backgroundColor = UIColor(
            named: "whiteColor"
        )
        
        containerView.layer.cornerRadius = 14
        
        // Username
        
        usernameLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 16
            )
        
        usernameLabel.textColor = UIColor(
            named: "on-surface"
        )
        
        // Rating
        
        ratingLabel.font =
            Resources.Fonts.Inter.semiBold(
                size: 14
            )
        
        ratingLabel.textColor = UIColor(
            named: "primary"
        )
        
        // Text
        
        textLabelView.font =
            Resources.Fonts.Inter.regular(
                size: 15
            )
        
        textLabelView.textColor = UIColor(
            named: "on-surface"
        )
        
        textLabelView.numberOfLines = 0
        
        // Date
        
        dateLabel.font =
            Resources.Fonts.Inter.regular(
                size: 12
            )
        
        dateLabel.textColor = UIColor(
            named: "on-surface-variant"
        )
    }
    
    // MARK: - Prepare
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        usernameLabel.text = nil
        ratingLabel.text = nil
        textLabelView.text = nil
        dateLabel.text = nil
    }
    
    // MARK: - Configure Cell
    
    func configure(
        with review: Review
    ) {
        
        usernameLabel.text = review.username
        
        ratingLabel.text =
            String(
                repeating: "★",
                count: review.rating
            )
        
        if review.text.isEmpty {
            
            textLabelView.isHidden = true
            
        } else {
            
            textLabelView.isHidden = false
            textLabelView.text = review.text
        }
        
        dateLabel.text =
            formatDate(
                review.createdAt
            )
    }
    
    // MARK: - Date
    
    private func formatDate(
        _ dateString: String
    ) -> String {
        
        guard let date = ISO8601DateFormatter().date(
            from: dateString
        ) else {
            return dateString
        }
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        
        return formatter.string(
            from: date
        )
    }
}
