//
//  HomeController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 16/08/26.
//

import UIKit
import CoreLocation

final class HomeController: BaseController {

    // MARK: - Data

    private let categories: [RestaurantCategory?] =
        [nil] + RestaurantCategory.allCases

    private var restaurants: [Restaurant] = []

    private var selectedCategoryIndex = 0

    private let networkService =
        NetworkService()

    private let distanceService =
        RestaurantDistanceService.shared

    private var currentLocation: CLLocation?

    // MARK: - Restaurant Sections

    private var selectedCategory:
        RestaurantCategory? {

        categories[selectedCategoryIndex]
    }

    private var restaurantsByCategory:
        [Restaurant] {

        guard let selectedCategory else {
            return restaurants
        }

        return restaurants.filter { restaurant in

            restaurant.category
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                )
                .caseInsensitiveCompare(
                    selectedCategory.rawValue
                ) == .orderedSame
        }
    }

    private var featuredRestaurants:
        [Restaurant] {

        restaurants.filter {
            $0.isFeatured
        }
    }

    private var popularRestaurants:
        [Restaurant] {

        guard let currentLocation else {
            return []
        }

        return restaurants.filter { restaurant in

            guard restaurant.isPopular else {
                return false
            }

            let distance =
                distanceService.distanceInMeters(
                    from: currentLocation,
                    to: restaurant
                )

            return distance <= 3_000
        }
    }

    // MARK: - Views

    private let headerView =
        HomeHeaderView()

    private lazy var collectionView:
        UICollectionView = {

        let layout =
            UICollectionViewCompositionalLayout {
                [weak self]
                sectionIndex,
                environment in

                guard let self else {
                    return nil
                }

                return self.createSection(
                    for: sectionIndex,
                    environment: environment
                )
            }

        let collectionView =
            UICollectionView(
                frame: .zero,
                collectionViewLayout: layout
            )

        collectionView.backgroundColor =
            .clear

        collectionView.showsVerticalScrollIndicator =
            false

        // MARK: Cells

        collectionView.register(
            CategoryCell.self,
            forCellWithReuseIdentifier:
                "CategoryCell"
        )

        collectionView.register(
            RestaurantByCategoryCell.self,
            forCellWithReuseIdentifier:
                "RestaurantByCategoryCell"
        )

        collectionView.register(
            FeaturedRestaurantCell.self,
            forCellWithReuseIdentifier:
                "FeaturedRestaurantCell"
        )

        collectionView.register(
            PopularRestaurantCell.self,
            forCellWithReuseIdentifier:
                "PopularRestaurantCell"
        )

        // MARK: Section Header

        collectionView.register(
            SectionHeaderView.self,
            forSupplementaryViewOfKind:
                UICollectionView
                    .elementKindSectionHeader,
            withReuseIdentifier:
                "SectionHeaderView"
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

        view.addSubview(
            headerView
        )

        view.addSubview(
            collectionView
        )
    }

    // MARK: - Layout

    override func layoutViews() {

        headerView.translatesAutoresizingMaskIntoConstraints =
            false

        collectionView.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            // MARK: Header

            headerView.topAnchor.constraint(
                equalTo:
                    view.safeAreaLayoutGuide.topAnchor,
                constant: 20
            ),

            headerView.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 20
            ),

            headerView.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -20
            ),

            headerView.heightAnchor.constraint(
                equalToConstant: 56
            ),

            // MARK: Collection View

            collectionView.topAnchor.constraint(
                equalTo:
                    headerView.bottomAnchor,
                constant: 28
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

        collectionView.showsVerticalScrollIndicator =
            false

        fetchRestaurants()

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

                if location != nil {

                    self.collectionView.reloadData()

                } else {

                    print(
                        "❌ Could not get user location."
                    )
                }
            }
        }
    }
}

// MARK: - API

private extension HomeController {

    func fetchRestaurants() {

        Task { [weak self] in

            guard let self else {
                return
            }

            do {

                let fetchedRestaurants =
                    try await networkService
                        .fetchRestaurants()

                await MainActor.run {

                    self.restaurants =
                        fetchedRestaurants

                    self.collectionView.reloadData()
                }

            } catch {

                print(
                    "❌ Failed to load restaurants:",
                    error
                )
            }
        }
    }
}

// MARK: - Compositional Layout

private extension HomeController {

    func createSection(
        for sectionIndex: Int,
        environment:
            NSCollectionLayoutEnvironment
    ) -> NSCollectionLayoutSection {

        switch sectionIndex {

        case 0:
            return createCategoriesSection()

        case 1:
            return createRestaurantsByCategorySection()

        case 2:
            return createFeaturedSection()

        case 3:
            return createPopularSection()

        default:
            return createCategoriesSection()
        }
    }

    // MARK: - Categories

    func createCategoriesSection()
        -> NSCollectionLayoutSection {

        let itemSize =
            NSCollectionLayoutSize(
                widthDimension:
                    .fractionalWidth(1.0),
                heightDimension:
                    .fractionalHeight(1.0)
            )

        let item =
            NSCollectionLayoutItem(
                layoutSize: itemSize
            )

        let groupSize =
            NSCollectionLayoutSize(
                widthDimension:
                    .absolute(100),
                heightDimension:
                    .absolute(44)
            )

        let group =
            NSCollectionLayoutGroup.horizontal(
                layoutSize: groupSize,
                subitems: [item]
            )

        let section =
            NSCollectionLayoutSection(
                group: group
            )

        section.orthogonalScrollingBehavior =
            .continuous

        section.interGroupSpacing = 10

        section.contentInsets =
            NSDirectionalEdgeInsets(
                top: 0,
                leading: 24,
                bottom: 30,
                trailing: 24
            )

        section.boundarySupplementaryItems = [
            createHeader()
        ]

        return section
    }

    // MARK: - Restaurants By Category

    func createRestaurantsByCategorySection()
        -> NSCollectionLayoutSection {

        let itemSize =
            NSCollectionLayoutSize(
                widthDimension:
                    .absolute(280),
                heightDimension:
                    .absolute(264)
            )

        let item =
            NSCollectionLayoutItem(
                layoutSize: itemSize
            )

        let group =
            NSCollectionLayoutGroup.horizontal(
                layoutSize: itemSize,
                subitems: [item]
            )

        let section =
            NSCollectionLayoutSection(
                group: group
            )

        section.orthogonalScrollingBehavior =
            .continuous

        section.interGroupSpacing = 16

        section.contentInsets =
            NSDirectionalEdgeInsets(
                top: 0,
                leading: 24,
                bottom: 34,
                trailing: 24
            )

        section.boundarySupplementaryItems = [
            createHeader()
        ]

        return section
    }

    // MARK: - Featured

    func createFeaturedSection()
        -> NSCollectionLayoutSection {

        let itemSize =
            NSCollectionLayoutSize(
                widthDimension:
                    .absolute(280),
                heightDimension:
                    .absolute(264)
            )

        let item =
            NSCollectionLayoutItem(
                layoutSize: itemSize
            )

        let group =
            NSCollectionLayoutGroup.horizontal(
                layoutSize: itemSize,
                subitems: [item]
            )

        let section =
            NSCollectionLayoutSection(
                group: group
            )

        section.orthogonalScrollingBehavior =
            .continuous

        section.interGroupSpacing = 16

        section.contentInsets =
            NSDirectionalEdgeInsets(
                top: 0,
                leading: 24,
                bottom: 34,
                trailing: 24
            )

        section.boundarySupplementaryItems = [
            createHeader()
        ]

        return section
    }

    // MARK: - Popular

    func createPopularSection()
        -> NSCollectionLayoutSection {

        let itemSize =
            NSCollectionLayoutSize(
                widthDimension:
                    .fractionalWidth(1.0),
                heightDimension:
                    .absolute(120)
            )

        let item =
            NSCollectionLayoutItem(
                layoutSize: itemSize
            )

        let group =
            NSCollectionLayoutGroup.vertical(
                layoutSize: itemSize,
                subitems: [item]
            )

        let section =
            NSCollectionLayoutSection(
                group: group
            )

        section.interGroupSpacing = 16

        section.contentInsets =
            NSDirectionalEdgeInsets(
                top: 0,
                leading: 24,
                bottom: 40,
                trailing: 24
            )

        section.boundarySupplementaryItems = [
            createHeader()
        ]

        return section
    }

    // MARK: - Section Header

    func createHeader()
        -> NSCollectionLayoutBoundarySupplementaryItem {

        let size =
            NSCollectionLayoutSize(
                widthDimension:
                    .fractionalWidth(1.0),
                heightDimension:
                    .absolute(36)
            )

        return NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: size,
            elementKind:
                UICollectionView
                    .elementKindSectionHeader,
            alignment: .top
        )
    }
}

// MARK: - UICollectionViewDataSource

extension HomeController:
    UICollectionViewDataSource {

    func numberOfSections(
        in collectionView:
            UICollectionView
    ) -> Int {

        return 4
    }

    func collectionView(
        _ collectionView:
            UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {

        switch section {

        case 0:
            return categories.count

        case 1:
            return restaurantsByCategory.count

        case 2:
            return featuredRestaurants.count

        case 3:
            return popularRestaurants.count

        default:
            return 0
        }
    }

    func collectionView(
        _ collectionView:
            UICollectionView,
        cellForItemAt indexPath:
            IndexPath
    ) -> UICollectionViewCell {

        switch indexPath.section {

        // MARK: Categories

        case 0:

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
                ?? Resources.Strings.Common.all

            cell.configure(
                title: title,
                isSelected:
                    indexPath.item ==
                    selectedCategoryIndex
            )

            return cell

        // MARK: Restaurants By Category

        case 1:

            let cell =
                collectionView.dequeueReusableCell(
                    withReuseIdentifier:
                        "RestaurantByCategoryCell",
                    for: indexPath
                ) as! RestaurantByCategoryCell

            let restaurant =
                restaurantsByCategory[
                    indexPath.item
                ]

            cell.configure(
                imageURL: restaurant.imageURL,
                title: restaurant.name,
                category: localizedCategory(for: restaurant),
                price: restaurant.price,
                rating: String(
                    format: "%.1f",
                    restaurant.ratingValue
                ),
                distance: distanceText(for: restaurant),
                openingTime: restaurant.openingTime,
                closingTime: restaurant.closingTime
            )

            return cell

        // MARK: Featured

        case 2:

            let cell =
                collectionView.dequeueReusableCell(
                    withReuseIdentifier:
                        "FeaturedRestaurantCell",
                    for: indexPath
                ) as! FeaturedRestaurantCell

            let restaurant =
                featuredRestaurants[
                    indexPath.item
                ]
           
            cell.configure(
                imageURL: restaurant.imageURL,
                title: restaurant.name,
                category: localizedCategory(for: restaurant),
                price: restaurant.price,
                rating: String(
                    format: "%.1f",
                    restaurant.ratingValue
                ),
                distance: distanceText(for: restaurant),
                openingTime: restaurant.openingTime,
                closingTime: restaurant.closingTime
            )

            return cell

        // MARK: Popular

        case 3:

            let cell =
                collectionView.dequeueReusableCell(
                    withReuseIdentifier:
                        "PopularRestaurantCell",
                    for: indexPath
                ) as! PopularRestaurantCell

            let restaurant =
                popularRestaurants[
                    indexPath.item
                ]

            cell.configure(
                imageURL:
                    restaurant.imageURL,
                title:
                    restaurant.name,
                rating:
                    Double(
                        restaurant.rating
                    ) ?? 0,
                cuisine: localizedCategory(for: restaurant),
                distance:
                    distanceText(
                        for: restaurant
                    ),
                openingTime:
                    restaurant.openingTime,
                closingTime:
                    restaurant.closingTime
            )

            return cell

        default:

            return UICollectionViewCell()
        }
    }

    // MARK: Section Headers

    func collectionView(
        _ collectionView:
            UICollectionView,
        viewForSupplementaryElementOfKind kind:
            String,
        at indexPath:
            IndexPath
    ) -> UICollectionReusableView {

        guard kind ==
                UICollectionView
                    .elementKindSectionHeader
        else {

            return UICollectionReusableView()
        }

        let header =
            collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier:
                    "SectionHeaderView",
                for: indexPath
            ) as! SectionHeaderView

        switch indexPath.section {

        // MARK: Categories

        case 0:

            header.configure(
                title:
                    Resources.Strings.Home.categories,
                showSeeAll: false
            )

        // MARK: Restaurants By Category

        case 1:

            let title: String

            if let category = selectedCategory {

                title = String(
                    format: Resources.Strings.Home.categoryRestaurants,
                    category.localizedTitle,
                    restaurantsByCategory.count
                )

            } else {

                title = String(
                    format: Resources.Strings.Home.allRestaurants,
                    restaurantsByCategory.count
                )
            }

            header.configure(
                title: title,
                showSeeAll: true
            ) { [weak self] in

                guard let self else {
                    return
                }

                let controller =
                    AllRestaurantsController(
                        restaurants: self.restaurants,
                        selectedCategory: self.selectedCategory
                    )

                self.navigationController?
                    .pushViewController(
                        controller,
                        animated: true
                    )
            }

        // MARK: Featured

        case 2:

            header.configure(
                title:
                    Resources.Strings.Home
                        .featuredRestaurants,
                showSeeAll: false
            )

        // MARK: Popular

        case 3:

            header.configure(
                title:
                    Resources.Strings.Home
                        .popularNearYou,
                showSeeAll: false
            )

        default:
            break
        }

        return header
    }
}

// MARK: - UICollectionViewDelegate

extension HomeController:
    UICollectionViewDelegate {

    func collectionView(
        _ collectionView:
            UICollectionView,
        didSelectItemAt indexPath:
            IndexPath
    ) {

        // MARK: Category

        if indexPath.section == 0 {

            selectedCategoryIndex =
                indexPath.item

            collectionView.reloadSections(
                IndexSet(
                    integersIn: 0...1
                )
            )

            return
        }

        // MARK: Restaurants By Category

        if indexPath.section == 1 {

            let restaurant =
                restaurantsByCategory[
                    indexPath.item
                ]

            let detailController =
                RestaurantDetailController(
                    restaurant: restaurant
                )

            navigationController?
                .pushViewController(
                    detailController,
                    animated: true
                )

            return
        }

        // MARK: Featured

        if indexPath.section == 2 {

            let restaurant =
                featuredRestaurants[
                    indexPath.item
                ]

            let detailController =
                RestaurantDetailController(
                    restaurant: restaurant
                )

            navigationController?
                .pushViewController(
                    detailController,
                    animated: true
                )

            return
        }

        // MARK: Popular

        if indexPath.section == 3 {

            let restaurant =
                popularRestaurants[
                    indexPath.item
                ]

            let detailController =
                RestaurantDetailController(
                    restaurant: restaurant
                )

            navigationController?
                .pushViewController(
                    detailController,
                    animated: true
                )
        }
    }
}

// MARK: - SectionHeaderView

final class SectionHeaderView:
    UICollectionReusableView {

    private var onSeeAllTapped:
        (() -> Void)?

    private let titleLabel =
        UILabel()

    private let seeAllButton:
        UIButton = {

        let button =
            UIButton(
                type: .system
            )

        button.setTitle(
            Resources.Strings.Common.seeAll,
            for: .normal
        )

        button.titleLabel?.font =
            Resources.Fonts.Manrope
                .semiBold(
                    size: 14
                )

        button.setTitleColor(
            UIColor(
                named: "primary"
            ),
            for: .normal
        )

        return button
    }()

    override init(
        frame: CGRect
    ) {

        super.init(
            frame: frame
        )

        addViews()
        layoutViews()
        configure()

        seeAllButton.addTarget(
            self,
            action:
                #selector(
                    seeAllButtonTapped
                ),
            for:
                .touchUpInside
        )
    }

    required init?(
        coder: NSCoder
    ) {

        fatalError(
            "init(coder:) has not been implemented"
        )
    }

    private func addViews() {

        addSubview(
            titleLabel
        )

        addSubview(
            seeAllButton
        )
    }

    private func layoutViews() {

        titleLabel.translatesAutoresizingMaskIntoConstraints =
            false

        seeAllButton.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            titleLabel.leadingAnchor.constraint(
                equalTo:
                    leadingAnchor
            ),

            titleLabel.centerYAnchor.constraint(
                equalTo:
                    centerYAnchor
            ),

            seeAllButton.trailingAnchor.constraint(
                equalTo:
                    trailingAnchor
            ),

            seeAllButton.centerYAnchor.constraint(
                equalTo:
                    centerYAnchor
            )
        ])
    }

    private func configure() {

        titleLabel.font =
            Resources.Fonts.Manrope
                .semiBold(
                    size: 19
                )

        titleLabel.textColor =
            UIColor(
                named: "on-surface"
            )
    }

    func configure(
        title: String,
        showSeeAll: Bool,
        onSeeAllTapped:
            (() -> Void)? = nil
    ) {

        titleLabel.text =
            title

        seeAllButton.isHidden =
            !showSeeAll

        self.onSeeAllTapped =
            onSeeAllTapped
    }

    @objc private func seeAllButtonTapped() {

        onSeeAllTapped?()
    }
}

// MARK: - Distance

private extension HomeController {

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
// MARK: - Category Localization

private extension HomeController {

    func localizedCategory(
        for restaurant: Restaurant
    ) -> String {

        RestaurantCategory(
            rawValue: restaurant.category
        )?.localizedTitle
        ?? restaurant.category
    }
}

