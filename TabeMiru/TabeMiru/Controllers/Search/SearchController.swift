//
//  SearchController.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 19/08/26.
//

import UIKit
import CoreLocation

final class SearchController: BaseController {

    // MARK: - Data

    private var restaurants: [Restaurant] = []

    private var searchResults: [Restaurant] = []

    private let networkService = NetworkService()

    private let distanceService =
        RestaurantDistanceService.shared

    private var currentLocation: CLLocation?

    private var isSearching: Bool {

        guard let text = searchBar.text else {
            return false
        }

        return !text
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
    }

    private var displayedRestaurants: [Restaurant] {

        if isSearching {
            return searchResults
        }

        return restaurants
    }

    // MARK: - Search Bar

    private let searchBar: UISearchBar = {

        let searchBar = UISearchBar()

        searchBar.placeholder =
            Resources.Strings.Search.placeholder

        searchBar.searchBarStyle = .minimal

        searchBar.backgroundImage = UIImage()

        searchBar.searchTextField.font =
            Resources.Fonts.Manrope.regular(
                size: 15
            )

        searchBar.searchTextField.textColor =
            UIColor(
                named: "on-surface"
            )

        searchBar.searchTextField.backgroundColor =
            UIColor(
                named: "inActive"
            )

        searchBar.searchTextField.layer.cornerRadius = 14

        searchBar.searchTextField.clipsToBounds = true

        searchBar.searchTextField.leftView?.tintColor =
            UIColor(
                named: "on-surface-variant"
            )

        return searchBar
    }()

    // MARK: - Empty State

    private let emptyTitleLabel: UILabel = {

        let label = UILabel()

        label.font =
            Resources.Fonts.Manrope.semiBold(
                size: 20
            )

        label.textColor =
            UIColor(
                named: "on-surface"
            )

        label.textAlignment = .center

        label.numberOfLines = 0

        label.text =
            "search_no_results".localized

        return label
    }()

    private let emptyMessageLabel: UILabel = {

        let label = UILabel()

        label.font =
            Resources.Fonts.Manrope.regular(
                size: 14
            )

        label.textColor =
            UIColor(
                named: "on-surface-variant"
            )

        label.textAlignment = .center

        label.numberOfLines = 0

        label.text =
            "search_no_results_message".localized

        return label
    }()

    private lazy var emptyStackView: UIStackView = {

        let stack = UIStackView(
            arrangedSubviews: [
                emptyTitleLabel,
                emptyMessageLabel
            ]
        )

        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 8

        return stack
    }()

    // MARK: - Collection View

    private lazy var collectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .vertical

        layout.minimumLineSpacing = 12

        layout.sectionInset = UIEdgeInsets(
            top: 0,
            left: 20,
            bottom: 30,
            right: 20
        )

        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        collectionView.backgroundColor = .clear

        collectionView.showsVerticalScrollIndicator = false

        collectionView.register(
            AllRestaurantCell.self,
            forCellWithReuseIdentifier: "AllRestaurantCell"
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
            true,
            animated: false
        )
    }

    // MARK: - Add Views

    override func addViews() {

        view.addSubview(searchBar)

        view.addSubview(collectionView)

        view.addSubview(emptyStackView)

        searchBar.delegate = self

        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )

        tapGesture.cancelsTouchesInView = false

        view.addGestureRecognizer(tapGesture)
    }
    
    // MARK: - Keyboard

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    // MARK: - Layout

    override func layoutViews() {

        searchBar.translatesAutoresizingMaskIntoConstraints = false

        collectionView.translatesAutoresizingMaskIntoConstraints =
            false

        emptyStackView.translatesAutoresizingMaskIntoConstraints =
            false

        NSLayoutConstraint.activate([

            // MARK: Search Bar

            searchBar.topAnchor.constraint(
                equalTo:
                    view.safeAreaLayoutGuide.topAnchor,
                constant: 16
            ),

            searchBar.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 20
            ),

            searchBar.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -20
            ),

            searchBar.heightAnchor.constraint(
                equalToConstant: 48
            ),

            // MARK: Collection View

            collectionView.topAnchor.constraint(
                equalTo:
                    searchBar.bottomAnchor,
                constant: 20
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
            ),

            // MARK: Empty State

            emptyStackView.centerXAnchor.constraint(
                equalTo:
                    view.centerXAnchor
            ),

            emptyStackView.centerYAnchor.constraint(
                equalTo:
                    view.centerYAnchor
            ),

            emptyStackView.leadingAnchor.constraint(
                equalTo:
                    view.leadingAnchor,
                constant: 40
            ),

            emptyStackView.trailingAnchor.constraint(
                equalTo:
                    view.trailingAnchor,
                constant: -40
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

        emptyStackView.isHidden = true

        fetchRestaurants()

        requestLocation()
    }
}

// MARK: - API

private extension SearchController {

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

                    self.updateEmptyState()

                }

            } catch {

                print(
                    "❌ Search restaurants error:",
                    error
                )
            }
        }
    }
}

// MARK: - Location

private extension SearchController {

    func requestLocation() {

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
}

// MARK: - Search

private extension SearchController {

    func performSearch(
        text: String
    ) {

        let query =
            text
                .trimmingCharacters(
                    in: .whitespacesAndNewlines
                )
                .lowercased()

        // MARK: Empty search

        if query.isEmpty {

            searchResults = []


        }

        // MARK: Active search

        else {

            searchResults =
                restaurants.filter { restaurant in

                    let name =
                        restaurant.name
                            .lowercased()

                    let localizedCategory =
                        localizedCategory(
                            for:
                                restaurant.category
                        )
                        .lowercased()

                    let rawCategory =
                        restaurant.category
                            .trimmingCharacters(
                                in:
                                    .whitespacesAndNewlines
                            )
                            .lowercased()

                    return name.contains(query)
                        || localizedCategory
                            .contains(query)
                        || rawCategory
                            .contains(query)
                }

            // Полностью убираем "Категории"
        }

        collectionView.reloadData()

        updateEmptyState()

        updateCollectionViewPosition()
    }

    // MARK: - Empty State

    func updateEmptyState() {

        let shouldShowEmptyState =
            isSearching &&
            searchResults.isEmpty

        emptyStackView.isHidden =
            !shouldShowEmptyState

        collectionView.isHidden =
            shouldShowEmptyState
    }

    // MARK: - Collection Position

    func updateCollectionViewPosition() {

        // Во время поиска карточки должны
        // начинаться сразу после SearchBar.

        if isSearching {

            collectionView.contentInset =
                UIEdgeInsets(
                    top: 20,
                    left: 0,
                    bottom: 30,
                    right: 0
                )

        } else {

            collectionView.contentInset =
                .zero
        }
    }
}

// MARK: - Localization

private extension SearchController {

    func localizedCategory(
        for category: String
    ) -> String {

        let normalized =
            category
                .trimmingCharacters(
                    in:
                        .whitespacesAndNewlines
                )
                .lowercased()

        guard
            let restaurantCategory =
                RestaurantCategory.allCases.first(
                    where: {

                        $0.rawValue
                            .trimmingCharacters(
                                in:
                                    .whitespacesAndNewlines
                            )
                            .lowercased()
                        ==
                        normalized
                    }
                )
        else {

            return category
        }

        return restaurantCategory.localizedTitle
    }
}

// MARK: - Restaurant Status

private extension SearchController {

    func restaurantStatus(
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
}

// MARK: - Distance

private extension SearchController {

    func distanceText(
        for restaurant: Restaurant
    ) -> String {

        guard let currentLocation else {

            return Resources.Strings.Common.notProvided
        }

        return distanceService.distance(
            from:
                currentLocation,
            to:
                restaurant
        )
    }
}

// MARK: - UISearchBarDelegate

extension SearchController:
    UISearchBarDelegate {

    func searchBar(
        _ searchBar: UISearchBar,
        textDidChange searchText: String
    ) {

        performSearch(
            text: searchText
        )
    }

    func searchBarSearchButtonClicked(
        _ searchBar: UISearchBar
    ) {

        searchBar.resignFirstResponder()
    }

    func searchBarCancelButtonClicked(
        _ searchBar: UISearchBar
    ) {

        searchBar.text = ""

        performSearch(
            text: ""
        )

        searchBar.resignFirstResponder()
    }
}

// MARK: - UICollectionViewDataSource

extension SearchController:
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

        return displayedRestaurants.count
    }

    func collectionView(
        _ collectionView:
            UICollectionView,
        cellForItemAt indexPath:
            IndexPath
    ) -> UICollectionViewCell {

        let cell =
            collectionView.dequeueReusableCell(
                withReuseIdentifier:
                    "AllRestaurantCell",
                for:
                    indexPath
            ) as! AllRestaurantCell

        let restaurant =
            displayedRestaurants[
                indexPath.item
            ]

        cell.configure(
            imageURL:
                restaurant.image,
            title:
                restaurant.name,
            category:
                localizedCategory(
                    for:
                        restaurant.category
                ),
            status:
                restaurantStatus(
                    for:
                        restaurant
                ),
            rating:
                String(
                    format:
                        "%.1f",
                    restaurant.ratingValue
                ),
            distance:
                distanceText(
                    for:
                        restaurant
                )
        )

        return cell
    }
}

// MARK: - UICollectionViewDelegate

extension SearchController:
    UICollectionViewDelegate {

    func collectionView(
        _ collectionView:
            UICollectionView,
        didSelectItemAt indexPath:
            IndexPath
    ) {

        let restaurant =
            displayedRestaurants[
                indexPath.item
            ]

        let controller =
            RestaurantDetailController(
                restaurant:
                    restaurant
            )

        navigationController?.pushViewController(
            controller,
            animated: true
        )
    }
}

// MARK: - UICollectionViewDelegateFlowLayout

extension SearchController:
    UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView:
            UICollectionView,
        layout collectionViewLayout:
            UICollectionViewLayout,
        sizeForItemAt indexPath:
            IndexPath
    ) -> CGSize {

        let width =
            collectionView.bounds.width - 40

        return CGSize(
            width: width,
            height: 202
        )
    }
}
