//
//  AllRestaurantsController.swift
//  TabeMiru
//

import UIKit
import CoreLocation

final class AllRestaurantsController: BaseController {

    // MARK: - Data

    private let allRestaurants: [Restaurant]

    private let categories: [RestaurantCategory?] =
        [nil] + RestaurantCategory.allCases

    private var selectedCategoryIndex = 0

    private let distanceService =
        RestaurantDistanceService.shared

    private var currentLocation: CLLocation?

    private var selectedCategory: RestaurantCategory? {
        categories[selectedCategoryIndex]
    }

    private var restaurants: [Restaurant] {

        guard let selectedCategory else {
            return allRestaurants
        }

        return allRestaurants.filter { restaurant in

            restaurant.category
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                )
                .caseInsensitiveCompare(
                    selectedCategory.rawValue
                ) == .orderedSame
        }
    }

    // MARK: - Navigation Header

    private let navigationHeaderView = UIView()

    private let backButton: UIButton = {

        let button = UIButton(
            type: .system
        )

        button.setImage(
            UIImage(
                systemName: "chevron.left"
            ),
            for: .normal
        )

        button.tintColor = UIColor(
            named: "primary"
        )

        return button
    }()

    private let brandLabel: UILabel = {

        let label = UILabel()

        label.text = "TabeMiru"

        label.font =
            Resources.Fonts.Manrope.semiBold(
                size: 18
            )

        label.textColor = UIColor(
            named: "primary"
        )

        return label
    }()

    private let myRestaurantButton: UIButton = {

        let button = UIButton(
            type: .system
        )

        button.setImage(
            Resources.Images.TabBar.myRestaurant,
            for: .normal
        )

        button.tintColor = UIColor(
            named: "primary"
        )

        return button
    }()

    // MARK: - Init

    init(
        restaurants: [Restaurant],
        selectedCategory: RestaurantCategory? = nil
    ) {

        self.allRestaurants = restaurants

        if let selectedCategory,
           let index =
                ([nil] + RestaurantCategory.allCases)
                .firstIndex(
                    where: {
                        $0 == selectedCategory
                    }
                ) {

            self.selectedCategoryIndex = index

        } else {

            self.selectedCategoryIndex = 0
        }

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

    // MARK: - Views

    private let titleLabel: UILabel = {

        let label = UILabel()

        label.font =
            Resources.Fonts.Manrope.semiBold(
                size: 24
            )

        label.textColor = UIColor(
            named: "on-surface"
        )

        label.numberOfLines = 1

        return label
    }()

    private lazy var categoryCollectionView:
        UICollectionView = {

        let layout =
            UICollectionViewFlowLayout()

        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 8

        let collectionView =
            UICollectionView(
                frame: .zero,
                collectionViewLayout: layout
            )

        collectionView.backgroundColor = .clear

        collectionView.showsHorizontalScrollIndicator =
            false

        collectionView.register(
            CategoryCell.self,
            forCellWithReuseIdentifier:
                "CategoryCell"
        )

        collectionView.dataSource = self
        collectionView.delegate = self

        return collectionView
    }()

    private lazy var collectionView:
        UICollectionView = {

        let layout =
            UICollectionViewFlowLayout()

        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 12

        layout.sectionInset =
            UIEdgeInsets(
                top: 4,
                left: 20,
                bottom: 30,
                right: 20
            )

        let collectionView =
            UICollectionView(
                frame: .zero,
                collectionViewLayout: layout
            )

        collectionView.backgroundColor = .clear

        collectionView.showsVerticalScrollIndicator =
            false

        collectionView.register(
            AllRestaurantCell.self,
            forCellWithReuseIdentifier:
                "AllRestaurantCell"
        )

        collectionView.dataSource = self
        collectionView.delegate = self

        return collectionView
    }()

    // MARK: - Lifecycle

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
            navigationHeaderView
        )

        navigationHeaderView.addSubview(
            backButton
        )

        navigationHeaderView.addSubview(
            brandLabel
        )

        navigationHeaderView.addSubview(
            myRestaurantButton
        )

        view.addSubview(
            titleLabel
        )

        view.addSubview(
            categoryCollectionView
        )

        view.addSubview(
            collectionView
        )

        myRestaurantButton.addTarget(
            self,
            action: #selector(
                myRestTapped
            ),
            for: .touchUpInside
        )

        backButton.addTarget(
            self,
            action: #selector(
                backButtonTapped
            ),
            for: .touchUpInside
        )
    }

    // MARK: - Layout

    override func layoutViews() {

        navigationHeaderView.translatesAutoresizingMaskIntoConstraints =
            false

        backButton.translatesAutoresizingMaskIntoConstraints =
            false

        brandLabel.translatesAutoresizingMaskIntoConstraints =
            false

        myRestaurantButton.translatesAutoresizingMaskIntoConstraints =
            false

        titleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        categoryCollectionView.translatesAutoresizingMaskIntoConstraints =
            false

        collectionView.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            navigationHeaderView.topAnchor.constraint(
                equalTo:
                    view.safeAreaLayoutGuide.topAnchor
            ),

            navigationHeaderView.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 20
            ),

            navigationHeaderView.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -20
            ),

            navigationHeaderView.heightAnchor.constraint(
                equalToConstant: 40
            ),

            backButton.leadingAnchor.constraint(
                equalTo:
                    navigationHeaderView.leadingAnchor
            ),

            backButton.centerYAnchor.constraint(
                equalTo:
                    navigationHeaderView.centerYAnchor
            ),

            backButton.widthAnchor.constraint(
                equalToConstant: 32
            ),

            backButton.heightAnchor.constraint(
                equalToConstant: 32
            ),

            brandLabel.centerXAnchor.constraint(
                equalTo:
                    navigationHeaderView.centerXAnchor
            ),

            brandLabel.centerYAnchor.constraint(
                equalTo:
                    navigationHeaderView.centerYAnchor
            ),

            myRestaurantButton.trailingAnchor.constraint(
                equalTo:
                    navigationHeaderView.trailingAnchor
            ),

            myRestaurantButton.centerYAnchor.constraint(
                equalTo:
                    navigationHeaderView.centerYAnchor
            ),

            myRestaurantButton.widthAnchor.constraint(
                equalToConstant: 32
            ),

            myRestaurantButton.heightAnchor.constraint(
                equalToConstant: 32
            ),

            titleLabel.topAnchor.constraint(
                equalTo:
                    navigationHeaderView.bottomAnchor,
                constant: 14
            ),

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 20
            ),

            titleLabel.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -20
            ),

            titleLabel.heightAnchor.constraint(
                equalToConstant: 32
            ),

            categoryCollectionView.topAnchor.constraint(
                equalTo:
                    titleLabel.bottomAnchor,
                constant: 8
            ),

            categoryCollectionView.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 20
            ),

            categoryCollectionView.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -20
            ),

            categoryCollectionView.heightAnchor.constraint(
                equalToConstant: 44
            ),

            collectionView.topAnchor.constraint(
                equalTo:
                    categoryCollectionView.bottomAnchor,
                constant: 10
            ),

            collectionView.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor
            ),

            collectionView.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor
            ),

            collectionView.bottomAnchor.constraint(
                equalTo:
                    view.bottomAnchor
            )
        ])
    }

    // MARK: - Configure

    override func configure() {

        super.configure()

        view.backgroundColor =
            UIColor(
                named: "background"
            )

        updateTitle()

        requestLocation()
    }

    // MARK: - Location

    private func requestLocation() {

        Task { [weak self] in

            guard let self else {
                return
            }

            let location =
                await RestaurantLocationService
                    .shared
                    .requestCurrentLocation()

            await MainActor.run {

                self.currentLocation =
                    location

                self.collectionView.reloadData()
            }
        }
    }

    // MARK: - Title

    private func updateTitle() {

        if let category = selectedCategory {

            titleLabel.text = String(
                format:
                    Resources.Strings.Home.categoryRestaurants,
                category.localizedTitle,
                restaurants.count
            )

        } else {

            titleLabel.text = String(
                format:
                    Resources.Strings.Home.allRestaurants,
                restaurants.count
            )
        }
    }

    // MARK: - Actions

    @objc private func backButtonTapped() {

        navigationController?.popViewController(
            animated: true
        )
    }

    @objc private func myRestTapped() {

        let controller =
            MyRestaurantController()

        navigationController?.pushViewController(
            controller,
            animated: true
        )
    }
}

// MARK: - Localization

private extension AllRestaurantsController {

    func localizedCategory(
        for restaurant: Restaurant
    ) -> String {

        let category =
            restaurant.category
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                )

        guard !category.isEmpty else {

            return Resources.Strings.Common.other
        }

        return RestaurantCategory.allCases
            .first { item in

                item.rawValue
                    .trimmingCharacters(
                        in: .whitespacesAndNewlines
                    )
                    .caseInsensitiveCompare(
                        category
                    ) == .orderedSame
            }?
            .localizedTitle
            ?? category
    }

    func localizedStatus(
        for restaurant: Restaurant
    ) -> String {

        let isOpen =
            RestaurantStatusService.shared.isOpen(
                openingTime:
                    restaurant.openingTime,
                closingTime:
                    restaurant.closingTime
            )

        return isOpen
            ? Resources.Strings.Common.open
            : Resources.Strings.Common.closed
    }

    func distanceText(
        for restaurant: Restaurant
    ) -> String {

        guard let currentLocation else {
            return "—"
        }

        return distanceService.distance(
            from: currentLocation,
            to: restaurant
        )
    }
}

// MARK: - UICollectionViewDataSource

extension AllRestaurantsController:
    UICollectionViewDataSource {

    func numberOfSections(
        in collectionView:
            UICollectionView
    ) -> Int {

        return 1
    }

    func collectionView(
        _ collectionView:
            UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {

        if collectionView ===
            categoryCollectionView {

            return categories.count
        }

        return restaurants.count
    }

    func collectionView(
        _ collectionView:
            UICollectionView,
        cellForItemAt indexPath:
            IndexPath
    ) -> UICollectionViewCell {

        // MARK: Categories

        if collectionView ===
            categoryCollectionView {

            let cell =
                collectionView.dequeueReusableCell(
                    withReuseIdentifier:
                        "CategoryCell",
                    for: indexPath
                ) as! CategoryCell

            let category =
                categories[indexPath.item]

            let title =
                category?.localizedTitle
                ?? Resources.Strings.Category.all

            cell.configure(
                title: title,
                isSelected:
                    indexPath.item ==
                    selectedCategoryIndex
            )

            return cell
        }

        // MARK: Restaurants

        let cell =
            collectionView.dequeueReusableCell(
                withReuseIdentifier:
                    "AllRestaurantCell",
                for: indexPath
            ) as! AllRestaurantCell

        let restaurant =
            restaurants[indexPath.item]

        let rating =
            String(
                format: "%.1f",
                restaurant.ratingValue
            )

        let category =
            localizedCategory(
                for: restaurant
            )

        let status =
            localizedStatus(
                for: restaurant
            )

        let distance =
            distanceText(
                for: restaurant
            )

        cell.configure(
            imageURL:
                restaurant.image,
            title:
                restaurant.name,
            category:
                category,
            status:
                status,
            rating:
                rating,
            distance:
                distance
        )

        return cell
    }
}

// MARK: - UICollectionViewDelegate

extension AllRestaurantsController:
    UICollectionViewDelegate {

    func collectionView(
        _ collectionView:
            UICollectionView,
        didSelectItemAt indexPath:
            IndexPath
    ) {

        if collectionView ===
            categoryCollectionView {

            selectedCategoryIndex =
                indexPath.item

            updateTitle()

            categoryCollectionView.reloadData()

            self.collectionView.reloadData()

            return
        }

        let restaurant =
            restaurants[indexPath.item]

        let detailController =
            RestaurantDetailController(
                restaurant: restaurant
            )

        navigationController?.pushViewController(
            detailController,
            animated: true
        )
    }
}

// MARK: - UICollectionViewDelegateFlowLayout

extension AllRestaurantsController:
    UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView:
            UICollectionView,
        layout collectionViewLayout:
            UICollectionViewLayout,
        sizeForItemAt indexPath:
            IndexPath
    ) -> CGSize {

        if collectionView ===
            categoryCollectionView {

            let category =
                categories[indexPath.item]

            let title =
                category?.localizedTitle
                ?? Resources.Strings.Category.all

            let font =
                Resources.Fonts.Manrope.regular(
                    size: 20
                )

            let width =
                title.size(
                    withAttributes: [
                        .font: font
                    ]
                ).width + 28

            return CGSize(
                width: max(
                    width,
                    80
                ),
                height: 40
            )
        }

        let width =
            collectionView.bounds.width - 40

        return CGSize(
            width: width,
            height: 202
        )
    }
}
